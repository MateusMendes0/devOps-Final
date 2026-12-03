job "devops-api" {
  type = "service"

  group "api" {
    count = 1

    network {
      port "http" {
        static = 8081
        to     = 8000
      }
    }

    task "api" {
      driver = "docker"

      config {
        image = "devops-api:local"
        ports = ["http"]
      }

      resources {
        cpu    = 100
        memory = 128
      }
    }
  }
}
