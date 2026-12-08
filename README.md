# Ответ к заданию «Продвинутые методы работы с Terraform»

## Задание 1

Скриншоты подключения к консоли и 
![img4](img4.png)

Скриншот вывода команды sudo nginx -t
![img5](img5.png)

Скриншот консоли ВМ yandex cloud с их метками
![img2](img2.png)

terraform console и скриншот содержимого модуля
![img3](img3.png)

## Задание 2

Скриншот информации из terraform console о своем модуле
![img6](img6.png)

## Задание 3

Скриншот terraform state list и удаление модулей
![img7](img7.png)

Скриншот terraform state list после импорта модулей
![img8](img8.png)

Использованные команды:
```
  936  terraform state list
  937  terraform state show module.vpc_dev.yandex_vpc_network.network
  938  terraform state show module.vpc_dev.yandex_vpc_subnet.subnet
  939  terraform state show 'module.marketing_vm.yandex_compute_instance.vm[0]'
  940  terraform state show 'module.analytics_vm.yandex_compute_instance.vm[0]'
  941  clear
  942  terraform state list
  943  terraform state rm module.vpc_dev
  944  terraform state rm module.marketing_vm
  945  terraform state rm module.analytics_vm
  946  terraform state list
  947  clear
  948  terraform import module.vpc_dev.yandex_vpc_network.network enpf4r4ipe5n3ebueajq
  949  terraform import module.vpc_dev.yandex_vpc_subnet.subnet
  950  terraform import module.vpc_dev.yandex_vpc_subnet.subnet e9bk8mbfrjvq78h59uhs
  951  terraform import 'module.marketing_vm.yandex_compute_instance.vm[0]' fhmduc32kj408nr41nvf
  952  terraform import 'module.analytics_vm.yandex_compute_instance.vm[0]' fhmpht9i9bn2g1pr9hec
  953  terraform state list
```


