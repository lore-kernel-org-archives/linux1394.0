Message-ID: <24089400.1059467424491.JavaMail.www@wwinf0501>
From: Alexis BERLEMONT <berlemont.hauw@wanadoo.fr>
Reply-To: berlemont.hauw@wanadoo.fr
Subject: Re: Re: ia64
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jul 29 01:31:12 2003
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Ben Collins <bcollins@debian.org>
Cc: linux1394-devel@lists.sourceforge.net

> Message du 28/07/03 20:34
> De : Ben Collins <bcollins@debian.org>
> A : berlemont.hauw@wanadoo.fr
> Copie =E0 : linux1394-devel@lists.sourceforge.net
> Objet : Re: ia64
> > [root@itanium2 testlibraw]# gcc iso_transfert.c -oiso -lraw1394 -lpth=
read
> > iso_transfert.c: In function `fonction_envoi':
> > iso_transfert.c:68: warning: return makes pointer from integer without =
a cast
>
> Source for this might help. I'd take a hard look at that compiler
> warning. It's there for a reason :)

In fact, I am quite sure this warning changes nothing. Here is the code we =
are dealing with :=20

void * fonction_envoi(void * arg)
{
  if(gettimeofday(& duree.timev, NULL) !=3D 0)
    {
      perror("gettimeofday");
      return -1;  <- line 68
    }

> > - I'm also stuck with a problem of isochronous transfer. I manage to se=
nd data from a computer to an another but I am not able to realise full dup=
lex communication. Each time, I have crashed the kernel !! If you want I ca=
n send you the code but it is unclear (I have tried nearly everything). I h=
ope you won't find this question too simple but I have just begun to progra=
m the 1394 port.
>
> How are you trying to do this? And how do you mean "crashed the kernel".
> DId it lockup solid, or did it spit out some debug messages or an oops?
> Providing that would help.
>

When this kind of problem occurs, I can not see any oops. In fact, it is my=
 fault, I have not been clear enough. After having run my program, I can't =
use the console anymore. But I can still connect to the machine. Starting f=
rom here, if try to kill my program, everything becomes static.

> Also, what kernel are you using, and which version of ieee1394 drivers?

I am using a kernel 2.4.21 and the drivers packaged with it.

Here is the code of my program :

#include "raw1394.h"
#include "csr.h"



raw1394handle_t handle;
int etat_tache;
quadlet_t buffer;
pthread_cond_t cond_arrivee =3D PTHREAD_COND_INITIALIZER;
pthread_mutex_t mutex_arrivee =3D PTHREAD_MUTEX_INITIALIZER;=20

const char not_compatible[] =3D "\
This libraw1394 does not work with your version of Linux. You need a differ=
ent
version that matches your kernel (see kernel help text for the raw1394 opti=
on to
find out which is the correct version).\n";

const char not_loaded[] =3D "\
This probably means that you don't have raw1394 support in the kernel or th=
at
you haven't loaded the raw1394 module.\n";

int my_iso_handler(raw1394handle_t handle, int channel,
                   size_t length, quadlet_t *data)
{
  //unsigned char iso_test[] =3D { 0x1, 0x23, 0x45, 0x67, 0x89, 0xab, 0xcd,=
 0xef };

/*    pthread_mutex_lock(&mutex_arrivee); */
/*    pthread_cond_signal(&cond_arrivee); */
/*    pthread_mutex_unlock(&mutex_arrivee); */

  printf("got iso from channel %d of %d bytes:", channel & 0x3f, length);

  /*raw1394_iso_write(handle, 4, 0, 0 , 1,
    sizeof(iso_test), (quadlet_t*) iso_test);*/

  while (length) {
    printf(" %02x", *data);
    data++;
    length--;
  }

  printf("\n");

        return 0;
}

void * fonction_envoi_reponse(void * arg)
{
  unsigned char iso_test[] =3D { 0x1, 0x23, 0x45, 0x67, 0x89, 0xab, 0xcd, 0=
xef };
  raw1394handle_t local_handle;
  int i, numcards;
  struct raw1394_portinfo pinf[16];=20

  while(etat_tache)
    {
      pthread_mutex_lock(&mutex_arrivee);
      pthread_cond_wait(&cond_arrivee, &mutex_arrivee);
      pthread_mutex_unlock(&mutex_arrivee);

      printf("avant local\n");
      raw1394_iso_write(handle, 4, 0, 0 , 1,
			sizeof(iso_test), (quadlet_t*) iso_test);
      printf("apres\n");

    }

  return  NULL;
}

void * fonction_signaux(void * arg)
{
  sigset_t masque;
  int numero_signal;
  sigemptyset(&masque);
  sigaddset(&masque, SIGINT);

  while(1)
    {
      //printf("hop5\n");
      sigwait(&masque, &numero_signal);
      //printf("hop6\n");
      if(numero_signal =3D=3D SIGINT)
	{
	  etat_tache =3D 0;
	  break;
	}
    }

  return NULL;
}

void * fonction_envoi(void * arg)
{

  struct pollfd pfd;

  pfd.fd =3D raw1394_get_fd(handle);
  pfd.events =3D POLLIN;
  pfd.revents =3D 0;

  while(etat_tache)
    {
      printf("hop\n");
      poll(&pfd, 1, 10);
      printf("hop2\n");
      raw1394_loop_iterate(handle);
      printf("hop3\n");
    }
=20=20
  return NULL;
}



int main(int argc, char **argv)
{
  int code_retour;
  void * retour_join =3D NULL;
  pthread_t thread_envoi;
  pthread_t thread_reponse;
  pthread_t thread_reception;
  pthread_t thread_signal;

  int retval;

  int retour_code;

  unsigned char iso_test[] =3D { 0x1, 0x23, 0x45, 0x67, 0x89, 0xab, 0xcd, 0=
xef };
  int i, numcards;
  struct raw1394_portinfo pinf[16];
=20=20
  handle =3D raw1394_new_handle();
  if (!handle) {
    if (!errno) {
      printf(not_compatible);
    } else {
      perror("couldn't get handle");
      printf(not_loaded);
    }
    exit(1);
  }

  printf(" Handle acquis\n");
  printf("Nombre de generation courant: %d\n", raw1394_get_generation(handl=
e));

  numcards =3D raw1394_get_port_info(handle, pinf, 16);
  if (numcards < 0) {
    perror("Impossible d'acceder aux infos de la carte");
                exit(1);
  } else {
    printf("%d carte(s) trouvees\n", numcards);
  }
=20=20
  if (!numcards) {
    exit(0);
  }
=20=20
  for (i =3D 0; i < numcards; i++) {
    printf("  nodes sur le bus : %2d, nom de la carte: %s\n", pinf[i].nodes,
	   pinf[i].name);
  }

  if (raw1394_set_port(handle, 0) < 0) {
    perror("Impossible de choisir la premiere carte trouv=E9e");
                exit(1);
  }
=20=20
  printf("Utilisation de la premiere carte trouvee: %d noeuds sur le bus, I=
D locale : %d, IRM %d\n",
	 raw1394_get_nodecount(handle),
	 raw1394_get_local_id(handle) & 0x3f,
	 raw1394_get_irm_id(handle) & 0x3f);

  printf("Installation du handler iso sur le noeud local\n");

  printf("avant\n");
  raw1394_set_iso_handler(handle, 2 , my_iso_handler);
  raw1394_start_iso_rcv(handle, 2);
  printf("apres\n");


  etat_tache =3D 1;

  /* Creation du thread d'envoi */
  code_retour =3D pthread_create(&thread_reponse, NULL, fonction_envoi_repo=
nse, NULL);
  if(code_retour !=3D 0)
    {
      fprintf(stderr, "%s\n", strerror(code_retour));
      exit(1);
    }
  code_retour =3D pthread_create(&thread_envoi, NULL, fonction_envoi, NULL);
  if(code_retour !=3D 0)
    {
      fprintf(stderr, "%s\n", strerror(code_retour));
      exit(1);
    }
  code_retour =3D pthread_create(&thread_signal, NULL, fonction_signaux, NU=
LL);
  if(code_retour !=3D 0)
    {
      fprintf(stderr, "%s\n", strerror(code_retour));
      exit(1);
    }

  pthread_join(thread_signal, &retour_join);
  pthread_join(thread_envoi, &retour_join);
  pthread_join(thread_reponse, &retour_join);

  exit(0);
}

thanks a lot !



> --
> Debian     - http://www.debian.org/
> Linux 1394 - http://www.linux1394.org/
> Subversion - http://subversion.tigris.org/
>=20
>
> -------------------------------------------------------
> This SF.Net email sponsored by: Free pre-built ASP.NET sites including
> Data Reports, E-commerce, Portals, and Forums are available now.
> Download today and enter to win an XBOX or Visual Studio .NET.
> http://aspnet.click-url.com/go/psa00100003ave/direct;at.aspnet_072303_01/=
01
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel



