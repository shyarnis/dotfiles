function floci-env --description 'Point AWS CLI/SDKs at Floci local AWS'
    set -gx AWS_ENDPOINT_URL http://localhost:4566
    set -gx AWS_DEFAULT_REGION us-east-1
    set -gx AWS_ACCESS_KEY_ID test
    set -gx AWS_SECRET_ACCESS_KEY test
end
