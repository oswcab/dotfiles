function ocp-p01 --wraps='export KUBECONFIG=$HOME/.kube/config-ocp-p01 && oc project' --description 'alias ocp-p01 export KUBECONFIG=$HOME/.kube/config-ocp-p01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-ocp-p01 && oc project $argv
end
