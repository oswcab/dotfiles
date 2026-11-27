function osp-p01 --wraps='export KUBECONFIG=$HOME/.kube/config-osp-p01 && oc project' --description 'alias osp-p01 export KUBECONFIG=$HOME/.kube/config-osp-p01 && oc project'
    export KUBECONFIG=$HOME/.kube/config-osp-p01 && oc project $argv
end
