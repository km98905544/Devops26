resource "local_file" "countries" {
  filename = "${path.module}/countries.txt"
  content  = "India"
}
