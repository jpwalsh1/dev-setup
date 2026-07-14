#!/usr/bin/env zsh

# ~/aws.sh
#
# Updated 2026:
# - Python 2 environment removed (EOL); boto replaced by boto3.
# - AWS CLI v2 is now a standalone install (brew install awscli), no longer
#   pip-installed into a virtualenv.
# - Spark/mrjob-era MapReduce tooling is deprecated/historical.

# Removed user's cached credentials
# This script might be run with .dots, which uses elevated privileges
sudo -K

echo "------------------------------"
echo "Setting up AWS."
echo "This script requires pip and virtualenvwrapper to be installed."
echo "See the pydata.sh script."

echo "------------------------------"
echo "Source virtualenvwrapper from ~/.extra"
source ~/.extra

# Install AWS CLI v2 system-wide (replaces the old pip-installed awscli)
brew install awscli

echo "------------------------------"
echo "Installing S3fs for mounting S3 buckets."
# NOTE: s3fs requires macfuse (brew install --cask macfuse) and a kernel
# extension approval on Apple Silicon. Consider `mountpoint-s3` instead.
brew install s3fs

###############################################################################
# Python 2 Virtual Environment                                                #
# DEPRECATED: Python 2 is EOL. mrjob and s3cmd were the Python 2 holdouts;   #
# mrjob is unmaintained, s3cmd now supports Python 3 (or use `aws s3`).      #
###############################################################################

#mkvirtualenv py2-data
#workon py2-data
#pip install boto awscli mrjob s3cmd

###############################################################################
# Python 3 Virtual Environment                                                #
###############################################################################

echo "------------------------------"
echo "Updating py3-data virtual environment with AWS modules."

# Create a Python3 data environment
# If this environment already exists from running pydata.sh,
# it will not be overwritten
mkvirtualenv --python="$(brew --prefix)/bin/python3" py3-data
workon py3-data

#pip install boto       # DEPRECATED: boto is dead; use boto3
pip install boto3
pip install awslogs
#pip install saws       # DEPRECATED: unmaintained; aws cli v2 has auto-prompt:
                        # aws --cli-auto-prompt
pip install sagemaker

# AWS CLI v2 autocomplete for zsh, added to ~/.extra
EXTRA_PATH=~/.extra
echo $EXTRA_PATH
if ! grep -q "aws_completer" $EXTRA_PATH 2>/dev/null; then
    echo "" >> $EXTRA_PATH
    echo "# Configure aws cli autocomplete (zsh), added by aws.sh" >> $EXTRA_PATH
    echo "autoload -Uz bashcompinit && bashcompinit" >> $EXTRA_PATH
    echo "complete -C '$(brew --prefix)/bin/aws_completer' aws" >> $EXTRA_PATH
fi
source $EXTRA_PATH

###############################################################################
# System-Wide Packages                                                       #
###############################################################################

# Check for Homebrew, install if we don't have it
if ! command -v brew &> /dev/null; then
  echo "Installing homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# Make sure we're using the latest Homebrew.
brew update

# brew install apache-spark

# Install Serverless Framework
npm install -g serverless
# Modern alternatives: AWS SAM (brew install aws-sam-cli) or CDK (npm i -g aws-cdk)
#brew install aws-sam-cli
#npm install -g aws-cdk

###############################################################################
# IPython Notebook Spark Integration                                          #
# DEPRECATED: the IPython "profile" system was removed in Jupyter 4 (2015).  #
# To use Spark in notebooks today: pip install pyspark, then use findspark   #
# or just import pyspark directly in Jupyter.                                 #
###############################################################################

#cp -r init/profile_pyspark/ ~/.ipython/profile_pyspark
#export SPARK_HOME='/usr/local/Cellar/apache-spark/1.4.1'   # DEPRECATED: ancient
#export PYSPARK_SUBMIT_ARGS='--master local[2] pyspark-shell'

echo "------------------------------"
echo "TODO: Update .aws/ with your AWS credentials and region, or run aws configure."
echo "      (Better: use aws configure sso / IAM Identity Center instead of long-lived keys.)"
echo "Script completed."
