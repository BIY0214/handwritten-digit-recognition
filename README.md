# Handwritten Digit Recognition

**18 classification methods implemented in NumPy**, connected to an image-processing pipeline, controlled MNIST experiments, and an interactive analysis application. The project covers classifier mathematics, feature engineering, experimental evaluation, and local inference without ready-made classifiers or a neural-network training framework.

中文：基于NumPy自行实现18种基础分类方法，结合HOG/PCA、真实MNIST实验与交互分析平台，研究图像表示、模型选择和训练规模对手写数字识别的影响。[中文运行说明](code/README.md)。

<p align="center">
  <img src="code/figures/demo_mnist_metrics.jpg" width="1100" alt="Actual local application showing the MNIST confusion matrix and per-class recall for the 60,000-image MLP; the selected zero-count cell contains no digit images">
</p>

*Actual application running locally: MNIST confusion matrix and per-class recall. A zero-count cell is selected, so no dataset images appear. The screenshot comes from the complete local research installation; its 27 saved models are not bundled in this distribution.*

## What is implemented

| Area | Technical work | Read the implementation |
|---|---|---|
| Classifiers | Explicit objectives, multiclass decisions, gradients, SMO updates, recursive tree construction, backpropagation, and Adam | [algorithms.py](code/algorithms.py) · [mathematical tests](code/tests/test_core.py) |
| Image representation | Foreground extraction, centering, deskewing, 324-dimensional HOG, training-fitted PCA, and consistent inference transforms | [features.py](code/features.py) · [data.py](code/data.py) |
| Experiments | Validation selection, feature ablation, parameter sensitivity, robustness, grouped evaluation, cross-dataset transfer, and training-scale comparisons | [experiments.py](code/experiments.py) · [MNIST experiments](code/mnist_extension.py) |
| Application | Handwriting and upload inputs, model switching, class scores, confusion-matrix filtering, error inspection, model comparison, and CSV export | [Flask backend](code/app.py) · [frontend](code/web) |

NumPy supplies arrays and linear algebra; Pillow handles image I/O, Flask serves inference, and Matplotlib produces figures. The code explicitly implements the classifier and optimization logic.

## Real MNIST results

All rows use the **same 10,000-image official test set**. Controlled-experiment settings were selected on 5,000 training and 1,000 validation images, then refitted on their 6,000-image union. The full-scale MLP reused that selected configuration with 60,000 training images.

| Model | Training images | Test accuracy | Correct / 10,000 |
|---|---:|---:|---:|
| Nearest class mean | 6,000 | 91.14% | 9,114 |
| Distance-weighted kNN | 6,000 | 96.50% | 9,650 |
| Gaussian LDA | 6,000 | 94.94% | 9,494 |
| Softmax regression | 6,000 | 96.08% | 9,608 |
| MLP, 96 hidden units | 6,000 | 97.20% | 9,720 |
| MLP, same configuration | 60,000 | **98.05%** | **9,805** |

<p align="center">
  <img src="code/figures/mnist_benchmark.png" width="1000" alt="Measured MNIST test accuracies, with the final MLP trained on 60,000 rather than 6,000 images">
</p>

The final two bars compare training scale rather than equal training budgets. These values come directly from [the controlled experiment](code/results/mnist_benchmark.json) and [the scale experiment](code/results/mnist_full_scale.json).

### Beyond a single accuracy number

The larger MLP corrected **133** errors made by the smaller model while introducing **48** new errors: a net gain of **85 correct predictions out of 10,000**. This [paired analysis](code/results/mnist_paired_scale.json) uses existing predictions on the same test examples; it does not describe a new training run.

<p align="center">
  <img src="code/figures/mnist_paired_errors.png" width="1000" alt="Paired MNIST analysis of corrected and newly introduced errors, with per-class error counts">
</p>

The full research project also examines preprocessing and feature ablations, parameter sensitivity, input perturbations, duplicate-image leakage, grouped splits, and transfer between datasets. Their procedures are retained in the source. Course-data models, course-specific records, and sample-derived illustrations are omitted from this distribution because publication rights have not been established. The MNIST aggregates above can be inspected independently.

## Algorithms from first principles

| Family | Base methods | Implementation details |
|---|---|---|
| Prototypes and neighbors | Nearest class mean; kNN | Explicit distances, stable ties, ordinary and inverse-distance voting |
| Density and Bayesian decisions | Gaussian NB; Bernoulli NB; Gaussian LDA; Gaussian QDA; Parzen | Smoothed likelihoods, covariance shrinkage, and log-domain density evaluation |
| Linear discriminants | Fisher OVO; perceptron; least mean square error; Ho–Kashyap; Softmax | Pairwise projections, mistake updates, regularized linear systems, margin iteration, and cross-entropy gradients |
| Margin and kernel methods | Linear SVM; RBF SVM; RBF kernel ridge | Balanced one-vs-rest hinge loss, pairwise SMO with error caching, and regularized kernel systems |
| Trees and ensembles | CART; random forest | Gini splits over quantile candidates, bootstrap sampling, random node features, and averaged leaf scores |
| Neural network | Single-hidden-layer MLP | He initialization, ReLU, stable cross-entropy, explicit backpropagation, L2 regularization, and Adam |

There are **18 base methods**, represented by 21 configurations in the original course benchmark. The 1-NN/weighted-kNN settings and averaged perceptron are variants rather than extra base methods. A validation-selected voting ensemble is evaluated separately. All 18 implementations remain available; the standard MNIST comparison above evaluates five of them.

HOG uses 4 × 4 cells, nine unsigned orientation bins, and overlapping 2 × 2-cell L2-Hys blocks. PCA is fitted on the training portion and its mean, components, and scale are reused for prediction. Bernoulli NB uses thresholded pixels instead.

Self-drawn teaching figures use explicitly constructed geometry, not dataset images: [kNN voting](code/figures/knn_vote.png), [SVM margins](code/figures/svm_margin.png), [Fisher projection](code/figures/fisher_projection.png), and [Bayesian decisions](code/figures/bayes_decision.png). These are explanatory diagrams, not experimental observations.

## Interactive application

The complete local application supports drawing and image upload, model switching, normalized-input inspection, class-score comparison, reference neighbors, an actual CART path, training curves, parameter studies, confusion matrices, and error browsing. Model loading and inference use the same NumPy pipelines as the experiments.

The application source is included unchanged. **This distribution has no pretrained models or image caches, and the current full interface expects course resources that are not distributed.** The screenshot documents the actual complete local application; cloning this repository alone does not reproduce that entire installation. Displayed normalized scores are not calibrated confidence estimates.

## Installation and runnable entry points

Original experiment environment: Windows, Python 3.13.5, NumPy 2.1.3. Dependency versions are pinned in [requirements.txt](code/requirements.txt).

```sh
git clone https://github.com/BIY0214/handwritten-digit-recognition.git
cd handwritten-digit-recognition
python -m pip install -r code/requirements.txt
```

### Run the data-independent tests

```sh
cd code
python -m pytest -q -p no:cacheprovider tests/test_core.py
```

The tests include finite-difference gradient checks and numerical checks for classifier behavior, SMO constraints, PCA, and feature extraction. They require no course images or saved models. Application tests and the full `verify.py` require omitted research resources and are not a fresh-clone verification command.

### Prepare standard MNIST locally

From the repository root:

```sh
python scripts/prepare_resources.py --mnist
```

The helper downloads the four IDX gzip files from the [CVDF mirror](https://github.com/cvdfoundation/mnist), verifies SHA-256 hashes, and applies the original normalization and saved 5,000/1,000 indices. No model is trained. Its message that the course cache is missing is expected for this distribution; `--check` checks the complete application and will continue to report it as incomplete.

### Optional: reproduce the existing 60,000-image MLP experiment

After preparing MNIST, run from `code/`:

```sh
python mnist_full_scale.py
```

This uses the saved validation records to recover the original hyperparameters and trains the existing implementation. It writes `models/mnist_full_MLP.pkl`, predictions, a plan, and summary metrics locally. **Training is optional, takes compute time, and overwrites matching generated files.** The original controlled-experiment runner continues into course-data transfer diagnostics, so it is retained as research source rather than presented as a complete MNIST-only command.

To inspect the regenerated pipeline without the course application, run from `code/`:

```python
import pickle
from pathlib import Path
import numpy as np

with Path("models/mnist_full_MLP.pkl").open("rb") as handle:
    pipeline = pickle.load(handle)  # load only your trusted local model
with np.load("data/mnist_subset_processed.npz") as data:
    prediction = pipeline.predict(data["test"][:10])
    print("predicted:", prediction)
    print("true:     ", data["test_y"][:10])
```

For the separately authorized complete installation, `python app.py --port 8765` from `code/` starts the existing interface at [http://127.0.0.1:8765](http://127.0.0.1:8765). No course data or models are downloaded by that command.

## Code map

| Entry point | Purpose |
|---|---|
| [algorithms.py](code/algorithms.py) · [features.py](code/features.py) | Classifier mathematics, optimization, image normalization, HOG, and PCA |
| [experiments.py](code/experiments.py) · [mnist_extension.py](code/mnist_extension.py) · [mnist_full_scale.py](code/mnist_full_scale.py) | Selection, comparison, robustness, transfer, and scale protocols |
| [similarity_audit.py](code/similarity_audit.py) · [grouped_experiment.py](code/grouped_experiment.py) | Similarity analysis and group-isolated evaluation procedures |
| [app.py](code/app.py) · [web/](code/web) | Local inference API and interactive analysis interface |
| [results/](code/results) · [figures/](code/figures) | Selected MNIST summaries, sample indices, aggregate plots, and teaching diagrams |
| [tests/](code/tests) · [verify.py](code/verify.py) | Core mathematics, application interfaces, and complete-installation verification |
| [prepare_resources.py](scripts/prepare_resources.py) | Resource preparation using the original preprocessing |

## Data and reuse

No course images, image-derived course illustrations, pretrained weights, image caches, or per-example prediction archives are distributed. The original 27 models and complete experimental records remain in the private research installation. Standard MNIST files are fetched by users from the authorized CVDF host, rather than redistributed here.

This distribution includes project-generated aggregate statistics and diagrams. It does not assign a dataset license based on a downloader's software license or a website footer. Sources, omitted materials, and figure provenance are documented in [THIRD_PARTY_NOTICES.md](THIRD_PARTY_NOTICES.md). A project-wide open-source license has not been selected.
