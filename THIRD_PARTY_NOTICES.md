# Data and third-party notices

## Scope of this distribution

The public candidate contains project source, tests, selected standard-MNIST summaries and index arrays, aggregate figures, self-drawn teaching geometry, and a sample-free screenshot of the actual application. It excludes all pretrained model files, raw datasets, processed image caches, per-example prediction archives, course-specific results, and figures that reproduce course digits or course-fitted representations.

The full private research project and its 27 saved models remain unchanged. Publication of source code does not grant permission to redistribute the omitted datasets or models. No project-wide software license is selected by this notice.

## Course dataset

The course materials do not establish public redistribution permission. Omitted artifacts include the 21 course-trained `.pkl` files, their saved feature matrices and support vectors, course sample manifests/splits/predictions, and the sample-derived `demo_studio`, `teacher_styles`, `preprocessing`, `feature_pipeline`, `cart_actual_path`, `pca_representation`, `mlp_network`, and `forest_aggregation` figures. Course raw images and caches are also omitted.

Some course-derived models retain individual training features, even though those features are not original pixels. They are not assumed to be freely distributable. The original repository history contains such artifacts and must remain private; the public candidate starts with a parentless commit and must be published to a separate empty repository, not merged with or substituted into that old history.

## Standard MNIST

Creators: Yann LeCun, Corinna Cortes, and Christopher J. C. Burges.

- [Original dataset website](http://yann.lecun.com/exdb/mnist/).
- [CVDF mirror](https://github.com/cvdfoundation/mnist). Its acknowledgement states that Prof. LeCun allowed CVDF to host the images and annotations. This identifies an authorized download source; it is not a general license for this project to redistribute every derived artifact.
- [TensorFlow Datasets catalog](https://www.tensorflow.org/datasets/catalog/mnist) for the 60,000/10,000 split and sample definition.
- [TensorFlow Datasets checksums](https://raw.githubusercontent.com/tensorflow/datasets/master/tensorflow_datasets/url_checksums/mnist.txt) for validating the four downloaded gzip files.

The direct original website could not be retrieved during this review. The checked first-party mirror/catalog did not establish a sufficiently explicit license for redistributing this project's sample-retaining MNIST model artifacts. Therefore the candidate distributes neither MNIST images nor any of the six MNIST weights, and includes no digit-image screenshot. Users can fetch data from CVDF and run the original training code locally under the applicable upstream terms.

Included MNIST JSONs contain project-generated metrics, configurations, counts, provenance, and analysis. The saved NPZ contains train/validation sample indices only, not images or labels. The full-scale plan lists accepted training indices. Aggregate figures visualize those metrics and do not embed dataset images. Neither a third-party Python package's software license nor the TensorFlow documentation page's footer is treated as a license for MNIST itself.

## Figure provenance

| Files in `code/figures/` | Origin |
|---|---|
| `demo_mnist_metrics.jpg` | Newly captured actual local interface; official-MNIST full-scale metrics with the zero-count true-0/predicted-4 filter selected. The capture is restricted to the controls and statistics panels; no digit examples are shown. It comes from the full private installation, not a claim that this distribution includes its models. |
| `mnist_benchmark.png/.svg`, `confusion_mnist_mlp.png/.svg`, `mnist_paired_errors.png/.svg` | Existing figures from saved aggregate MNIST results; no sample pixels. |
| `bayes_decision.png/.svg` | Self-drawn one-dimensional densities with specified means, variances, and priors. |
| `fisher_projection.png/.svg` | Self-drawn synthetic two-dimensional Gaussian geometry. |
| `knn_vote.png/.svg` | Self-drawn explicitly specified points and computed votes; synthetic coordinates are in `code/results/knn_illustration.json`. |
| `svm_margin.png/.svg` | Self-drawn specified margin geometry and hinge-loss function. |

The existing figure programs are retained as source. Some generate omitted course-dependent figures and therefore require authorized private resources; they are not presented as commands that recreate every figure from the public checkout.

## Algorithm references

The classification code explicitly implements NumPy operations and does not embed a third-party classifier implementation. The following materials support the mathematics and self-drawn explanations:

- Dalal N, Triggs B. Histograms of Oriented Gradients for Human Detection. CVPR, 2005. [Author-hosted paper](https://lear.inrialpes.fr/people/triggs/pubs/Dalal-cvpr05.pdf).
- Platt J C. Sequential Minimal Optimization: A Fast Algorithm for Training Support Vector Machines. MSR-TR-98-14, 1998. [Microsoft Research](https://www.microsoft.com/en-us/research/publication/sequential-minimal-optimization-a-fast-algorithm-for-training-support-vector-machines/).
- Kingma D P, Ba J. Adam: A Method for Stochastic Optimization. ICLR, 2015. [Paper](https://arxiv.org/abs/1412.6980).
- [Stanford CS229 SVM notes](https://see.stanford.edu/materials/aimlcs229/cs229-notes3.pdf), [CS231n neural-network notes](https://cs231n.github.io/neural-networks-1/), [Cornell tree/bagging notes](https://courses.cs.cornell.edu/cs4780/2024sp/lectures/lecturenote18.html), and [Toronto PCA notes](https://www.cs.toronto.edu/~jlucas/teaching/csc411/lectures/tut7_handout.pdf).

No paper, slide deck, textbook illustration, senior student's report/code, or personal course deliverable is included as a redistributed reference document.
