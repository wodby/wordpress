# Base image inputs shared by local builds and CI. Updated by wodby/images.
# Each digest identifies the complete multi-platform image index.
BASE_IMAGE_REPOSITORY := wodby/wordpress-php
BASE_IMAGE_VERSION_SUFFIX :=

BASE_IMAGE_DIGEST_8.2 := sha256:f5944cbf45ef01c25d0c693545835434e35421de451b377eb370ce7f7abd9488
BASE_IMAGE_DIGEST_8.2-r26 := sha256:e7dffc78c87ae9aeee802802aa422ca53c16289c7200ab3e98fb9023b7dc068f
BASE_IMAGE_DIGEST_8.3 := sha256:33b613c4eb54843ef18eda7ae9533b7d678e36a3b1485869941855a8354143d9
BASE_IMAGE_DIGEST_8.3-r26 := sha256:4418bd7ab795a5d2cb01174947502376aec449bbd94eb9e5bd42084782e23fe3
BASE_IMAGE_DIGEST_8.4 := sha256:e62aaea13cd56146778ef14fb790546e51386f63845ead12edb403f60d8371e1
BASE_IMAGE_DIGEST_8.4-r26 := sha256:cfe96216e52a2fd37d741bcd958732e85fe5fd794bd745b9aa20cbb7853f05f5
BASE_IMAGE_DIGEST_8.5 := sha256:d4869133f9b7cee0fbb08853522b1d5c60c0b037b94576f4efc8e552b93771ce
BASE_IMAGE_DIGEST_8.5-r26 := sha256:57a4dde84c993dcc126feb4e8f8c9d9b17eca6f97c17eed083a981f5afc6b9f1

# Fail before building when a version or variant has no reviewed pin.
BASE_IMAGE = $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG)@$(or $(BASE_IMAGE_DIGEST_$(BASE_IMAGE_TAG)),$(error No base image digest for $(BASE_IMAGE_REPOSITORY):$(BASE_IMAGE_TAG); update base-images.mk))
