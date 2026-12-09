# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:2d59daba6b220b1ec149d2db04d0f4525772a6a58381cacea3036e5cf3a21f72
BASE_IMAGE_DIGEST_8.2-r24 := sha256:d132a46f9da4c95d3a7cbc5bc53527bc3f3cea514b49b82edfc47fa669ad61d8
BASE_IMAGE_DIGEST_8.3 := sha256:d15579859ee32c42b1d9f2c88d93c3ff849190f268d387f6e39c277123e0fe3a
BASE_IMAGE_DIGEST_8.3-r24 := sha256:ba785df58b869cbcbcd59aac6af65edde87e9bf72f4d754c3ddf688265b9d51d
BASE_IMAGE_DIGEST_8.4 := sha256:8cbe5a12caff19b097bddfc1489035393617eac1fd7ad8a1aef769514edfb94d
BASE_IMAGE_DIGEST_8.4-r24 := sha256:96c0961f631c93ecf08e0ff9b09a793c7a1e09f646526000d925c3520404c12e
BASE_IMAGE_DIGEST_8.5 := sha256:b3566c2010c691e89eba94bcb31fbba611ce11935f052a11aa225dfb1c623ace
BASE_IMAGE_DIGEST_8.5-r24 := sha256:6c64ae321a01b92975b0cccabdaa426a0c1395ca27141b7a80fc7251c049dea3

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
