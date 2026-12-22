ANALISIS DE LOGS - KUBERNETES

## Log 01
En este log vemos un fallo al intentar descargar la imagen del repositorio "ghcr.io/acme-devops/holamundo:2.3.0". Esto lo podemos ver en las líneas 14-15, y explicado con más detalle en el bloque 50-58. Los estados de error que presenta el log son los siguientes:

NAME                         READY   STATUS             RESTARTS   AGE
holamundo-7d9c8b6f5d-x2k4q   0/1     **ImagePullBackOff**   0          6m12s
holamundo-7d9c8b6f5d-p8w7m   0/1     **ErrImagePull**       0          6m12s

- ErrImagenPull es un intento individual fallido al descargar la imagen.
- ImagenPullBackOff indica que ha habido varios intentos fallidos y que está incrementando el tiempo entre reintentos.

En este caso, para investigar una posible solución, hay que revisar el repositorio de acme-devops para ver si cuenta con el paquete del que se está intentando descargar la imagen y/o si lo tiene como público o privado.

## Log 02
En este log también vemos un fallo al intentar descargar la imagen, en este caso del repositorio "ghcr.io/acme-devops/latest". Esto se indica en la linea 14

NAME                         READY   STATUS             RESTARTS   AGE
holamundo-5c8f9d7b64-k7t2v   0/1     **ImagePullBackOff**   0          4m48s

Pero en este caso, viendo en los detalles de la descripción, vemos que es por un motivo diferente al anterior. En la linea 53 vemos un Warning que indica un FailedToRetrieveImagePullSecret, y se nos indica que puede que se produzca un fallo en el pull de la imagen debido a este motivo. El problema viene en que no se están pudiendo obtener las credenciales de acceso en el Secret de Kubernetes, lo cual produce a posteriori un fallo de autenticación y de autorización (mensaje de línea 55).
Esto lo podemos confirmar con el comando mostrado en el log `kubectl get secrets -n pre`, que n os indica que no hay recursos en el namespace pre, lo cual confirma el error que se nos estaba indicando en la parte superior.

Esto lo podemos solucionar creando correctamente el Secret con las credenciales de GitHub, y asociarlo al Deployment. Hay que crear el token en el apartado de GitHub -> GitHub Personal Access Tokens con permisos para descargar paquetes privados. Posteriormente, crear el Secret en Kubernetes:
kubectl create secret docker-registry ghcr-creds \
  --namespace pre \
  --docker-server=ghcr.io \
  --docker-username=USUARIO \
  --docker-password=TOKEN \
  --docker-email=EMAIL
Finalmente, hay que añadir las credenciales en el Deployment. Se puede aplicar el cambio directamente y comprobar el estado del rollout.

## Log 03
En este log vemos que hay una errata (?) -> Image: ghcr.io/acme-devops/holamudno:latest, aparte del error 401 que indica que, aunque contemos con el Secret de las credenciales guardado, no tenemos autorización para descargar la imagen.

## Log 04
Versiones distintas de java entre la que se ha compilado y la que se está utilizando para ejecutarla.

## Log 05


## Log 06


## Log 07