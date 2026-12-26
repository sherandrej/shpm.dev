# shpm.dev

My portfolio: one static Hugo page in a container, served by the Nginx that
already runs on my server. The text lives in `data/cv.yaml`.

```bash
docker build -t shpm-dev . && docker run --rm -p 8080:8080 shpm-dev
```

## Deploy

CI builds and publishes the image and prints its digest. Deployment is manual:

```bash
cd ansible
ansible-galaxy collection install -r requirements.yml
ansible-playbook site.yml -K -e site_image=ghcr.io/sherandrej/shpm.dev@sha256:...
```

The playbook tests the Nginx configuration and removes its own file if the test
fails, so the other service on that server is not affected.

The first run serves HTTP only. Issue the certificate on the server, then run
the playbook again:

```bash
cd /opt/immich
sudo docker compose run --rm --entrypoint certbot certbot certonly \
  --webroot -w /var/www/certbot -d shpm.dev -d www.shpm.dev \
  --key-type ecdsa --dry-run     # repeat without --dry-run
```

The font is [Archivo](https://github.com/Omnibus-Type/Archivo), SIL Open Font License.
