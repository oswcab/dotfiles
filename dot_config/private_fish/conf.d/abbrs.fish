# Docker
abbr --add dkrps "docker ps"
abbr --add dkrpsa "docker ps -a"
abbr --add dkri "docker images"
abbr --add dkrip "docker  inspect --format '{{ .NetworkSettings.IPAddress }}'"

# podman
abbr --add pps "podman ps"
abbr --add ppsa "podman ps -a"
abbr --add pimg "podman images"
abbr --add pimg "podman images"
abbr --add pins "podman inspect"
abbr --add psp "podman system prune"

# terraform
abbr --add tf terraform
abbr --add tfi terraform init
abbr --add tfv terraform validate
abbr --add tfp terraform plan
abbr --add tfa terraform apply
abbr --add tfd terraform destroy
abbr --add tfs terraform show
abbr --add tfst terraform state
abbr --add tfg terraform graph
abbr --add tfaaa terraform apply -auto-approve
abbr --add tff terraform fmt
abbr --add tfo terraform output

# kubectl
abbr -a k 'kubectl'
abbr -a kg 'kubectl get'
abbr -a kga 'kubectl get all'
abbr -a kgn 'kubectl get nodes'
abbr -a kgp 'kubectl get pods'
abbr -a kgpw 'kubectl get pods --wide'
abbr -a kge 'kubectl get events'
abbr -a kgs 'kubectl get svc'
abbr -a kd 'kubectl describe'
abbr -a ka 'kubectl apply -f'
abbr -a kx 'kubectl exec -it'
abbr -a kl 'kubectl logs'
abbr -a klf 'kubectl logs -f'
abbr -a kapi 'kubectl api-resources'
abbr -a kc 'kubectl create'
abbr -a kdel 'kubectl delete'

# oc
abbr -a o 'oc'
abbr -a og 'oc get'
abbr -a oga 'oc get all'
abbr -a ogp 'oc get pod'
abbr -a odp 'oc describe pod'
abbr -a ogpw 'oc get pod -o wide'
abbr -a ods 'oc describe service'
abbr -a ol 'oc logs'
abbr -a olf 'oc logs -f'
abbr -a ona 'oc new-app'
abbr -a ogb 'oc get builds'
abbr -a ogr 'oc get routes'
abbr -a oex 'oc export'
abbr -a ogs 'oc get service'

abbr -a sp 'see --page'
