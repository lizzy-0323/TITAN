package worker

import (
	"math"
	"sort"

	"github.com/lizzy-0323/TITAN/pkg/logger"
	"go.uber.org/zap"
)

// calculateAngularVolumeRatio 基于角度计算桶的体积丢失比例
// 参数：
//   - bucketID: 桶ID
//   - distance: 查询点到桶中心的距离
//   - totalBuckets: 总桶数量
//
// 返回：该桶被剪枝时的体积丢失比例
func (w *Worker) calculateAngularVolumeRatio(bucketID uint32, distance float64, totalBuckets int) float64 {
	// 获取桶的半径
	var radius float32
	if int(bucketID) < len(w.bucketRadiuses) {
		radius = w.bucketRadiuses[bucketID]
	} else {
		// 如果找不到半径信息，使用默认值
		radius = 1.0
	}

	// 计算角度：基于距离和半径的角度近似
	// 角度 ≈ arctan(radius / distance)
	// 使用快速查表法避免昂贵的 math.Atan 调用
	var angle float64
	if distance > 0 {
		angle = math.Atan(float64(radius) / distance)
	} else {
		// 距离为0时，角度最大为π/2
		angle = 1.5708 // π/2
	}

	// 计算体积权重：结合角度和距离的影响
	// 距离越远，角度越小，体积影响越小
	// distanceWeight := 1.0 / (1.0 + float64(distance))
	// volumeWeight := angularRatio * distanceWeight

	// 最终体积比例：基础比例 * 体积权重
	// 权重范围调整，避免过度影响
	// finalRatio := baseRatio * (0.5 + 0.5*volumeWeight)

	// 角度因子
	// distance -> 0, angle -> pi/2, volumeFactor -> 1
	// distance -> inf, angle -> 0, volumeFactor -> 0
	// angle -> 0, sin^2(angle)~=angle^2
	volumeFactor := angle * angle
	finalRatio := volumeFactor
	// finalRatio := baseRatio * (0.5 + 0.5*volumeFactor)

	logger.Debug("calculatteAngularVolumeRatio",
		zap.Float32("radius", radius),
		zap.Float64("distance", distance),
		zap.Float64("angle", angle),
	)

	return finalRatio
}

// pruneBuckets 实现剪枝算法，减少需要访问的桶数量
// 输入：候选桶集合（按距离升序排序）
// 输出：剪枝后的候选桶集合
// TODO: bucket在每个节点里都是升序，因此调用该函数前，不需要排序，因此该函数需要修改
func (w *Worker) pruneBuckets(nodeDict map[uint32]struct {
	Buckets   []uint32
	Distances []float32
}) map[uint32]struct {
	Buckets   []uint32
	Distances []float32
} {

	// 如果pruningLambda为0或负数，不进行剪枝
	if w.pruningLambda <= 0 {
		return nodeDict
	}

	result := make(map[uint32]struct {
		Buckets   []uint32
		Distances []float32
	}, len(nodeDict))

	totalOriginalBuckets := 0
	totalPrunedBuckets := 0

	// 为每个节点的桶进行剪枝
	for nodeIndex, buckets := range nodeDict {
		bucketCount := len(buckets.Buckets)
		totalOriginalBuckets += bucketCount

		cumulativeLossRatio := 0.0
		maxAllowedLoss := 1.0 - w.pruningLambda
		keepStartIdx := 0

		// 遍历所有桶，按距离从远到近判断是否剪枝
		for i := range bucketCount {
			bucketID := buckets.Buckets[i]
			distance := float64(buckets.Distances[i])

			currentLossRatio := w.calculateAngularVolumeRatio(bucketID, distance, bucketCount)

			// 如果累计丢失比例加上当前丢失比例仍在允许范围内，则剪枝该桶
			if (cumulativeLossRatio + currentLossRatio) <= maxAllowedLoss {
				cumulativeLossRatio += currentLossRatio
			} else {
				// 找到第一个不能剪枝的位置，后续全部保留
				keepStartIdx = i
				break
			}
		}
		totalPrunedBuckets += keepStartIdx

		if keepStartIdx < bucketCount {
			result[nodeIndex] = struct {
				Buckets   []uint32
				Distances []float32
			}{
				Buckets:   buckets.Buckets[keepStartIdx:],
				Distances: buckets.Distances[keepStartIdx:],
			}
		}
	}

	if totalPrunedBuckets > 0 && totalOriginalBuckets > 0 {
		logger.Debug("Pruning summary",
			zap.Int("totalOriginalBuckets", totalOriginalBuckets),
			zap.Int("totalPrunedBuckets", totalPrunedBuckets),
			zap.Float64("pruningRate", float64(totalPrunedBuckets)/float64(totalOriginalBuckets)),
			zap.Float64("pruningLambda", w.pruningLambda))
	}

	return result
}

func (w *Worker) sortBuckets(nodeDict map[uint32]struct {
	Buckets   []uint32
	Distances []float32
}) map[uint32]struct {
	Buckets   []uint32
	Distances []float32
} {
	result := make(map[uint32]struct {
		Buckets   []uint32
		Distances []float32
	}, len(nodeDict))

	for nodeID, data := range nodeDict {
		sort.Slice(data.Buckets, func(i, j int) bool {
			return data.Distances[i] > data.Distances[j]
		})
		result[nodeID] = struct {
			Buckets   []uint32
			Distances []float32
		}{
			Buckets:   data.Buckets,
			Distances: data.Distances,
		}
	}
	return result
}
