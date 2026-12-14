# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:1157f2ccc75d53a82cf12a51bc4c0fb21e47fb2dbfd06d4b5b2018d2e2f489fc
BASE_IMAGE_DIGEST_8.2-r25 := sha256:71a867a6a50d99500aad0d08c2db10c7a4411835be4ec3d58de528ef54b0c847
BASE_IMAGE_DIGEST_8.3 := sha256:fd014bf9708e2be7f876fdb46a4c8e835d538976591e23b6cba96f980b1bf9b1
BASE_IMAGE_DIGEST_8.3-r25 := sha256:7361701695f8ba0d97bb6167a378806cc6237a9a8239c1400f5b5aa8a1f6ddd0
BASE_IMAGE_DIGEST_8.4 := sha256:33c703bddf116e8be93da9999c8aa31d615f5e82129de4d5a45f3c8b780c9ce7
BASE_IMAGE_DIGEST_8.4-r25 := sha256:974d5b80754814e7d41175fe16ac829e10e0abf90b567ea6682f8090953f609c
BASE_IMAGE_DIGEST_8.5 := sha256:8b2e7934ddf57cd18425b5765a8afce33b9ba8eb5c8bbd3e100ec05505866abf
BASE_IMAGE_DIGEST_8.5-r25 := sha256:d768280455589b341b3d98c20200f86f37991aa617806c244a6de19f6910895d

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
