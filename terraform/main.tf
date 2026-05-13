terraform {
  # Using built-in local system execution to handle infrastructure
}

resource "null_resource" "clear_old_container" {
  provisioner "local-exec" {
    # Removes any previous container to prevent port conflict crashes
    command    = "docker rm -f deployed_by_terraform"
    on_failure = continue
  }
}

resource "null_resource" "deploy_app_container" {
  depends_on = [null_resource.clear_old_container]

  provisioner "local-exec" {
    # Provisions the container onto infrastructure port 8080
    command = "docker run -d --name deployed_by_terraform -p 8080:5000 my-devops-image:latest"
  }
}
