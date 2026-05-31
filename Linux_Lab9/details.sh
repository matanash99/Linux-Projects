echo "Date: $(date)"
echo "User: $USER"
echo "Hostname: $HOSTNAME"

echo "Alias:"
alias

echo "env:"
# We run 'env' here. This is the command we will check immediately after.
env

# Check the exit status ($?) of the last command (env)
if [ $? -eq 0 ]; then
    echo "Success"
else
    echo "Error"
fi