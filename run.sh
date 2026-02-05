#!/bin/bash
set -e

cd "$(dirname "$0")"

echo ">>> Packing fake config"

cd fake-config
npm pack --pack-destination ../
mv ../some-package-config-1.0.0.tgz ../fake-config-packed.tgz
cd ..

echo ">>> Setting up consumer"

cd consumer
rm -rf .yarn/install-state.gz .pnp.cjs .pnp.loader.mjs yarn.lock node_modules
touch yarn.lock
yarn

echo ">>> Running Stylelint"

yarn stylelint "test.css"
