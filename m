Message-Id: <20041213.082657.112626482.ppercot@free.fr>
Subject: A solution for bus resets
From: Patrick Percot <ppercot@free.fr>
Mime-Version: 1.0
Content-Type: Multipart/Mixed;
 boundary="--Next_Part(Mon_Dec_13_08:26:57_2004_712)--"
Content-Transfer-Encoding: 7bit
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Dec 12 23:28:01 2004
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-user@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

----Next_Part(Mon_Dec_13_08:26:57_2004_712)--
Content-Type: Text/Plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable

Hi all,

I found  a solution to  the problem I  described in the  thread "Problem
loading SCSI Host (kernel 2.6.9)".

I have added a timer after resets, and this solution works for me (there
is  no  need  to  remove  the   "else"  part  of  code  at  the  end  of
nodemgr_do_irm_duties function.=20

As  I think  that this  kind  of problems  can possibly  occur in  other
circumstances, I have added this timer in ohci_devctl function. It makes
the solution more global.

The  duration of  the timer  (0.2 HZ)  is probably  a bit  long  for the
hardware, I  will make tests to check  other values, but as  it needs to
restart  the machine,  and as  the problem  does not  occur  during each
reboot, it's long to do :)

=C0+
PP
--=20
=C0 NO=CBL, NE MANGEZ PAS DE FOIE GRAS : http://www.stopgavage.com

Groupe Morbihannais d'Utilisateurs de Logiciels Libres http://www.tuxbihan.=
org
GPG fingerprint =3D 1A4F E154 3D2C A20E E4CA  A543 7951 C5C2 E44A A0B5

Patrick Percot.

----Next_Part(Mon_Dec_13_08:26:57_2004_712)--
Content-Type: Text/Plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline; filename="ohci139.c.patch"

--- ohci1394.c.ori	2004-12-13 08:23:05.000000000 +0100
+++ ohci1394.c	2004-12-13 07:37:39.000000000 +0100
@@ -897,6 +897,9 @@ static int ohci_transmit(struct hpsb_hos
 	return 1;
 }
 
+wait_queue_head_t reset_wait_queue;
+DECLARE_WAIT_QUEUE_HEAD(reset_wait_queue);
+
 static int ohci_devctl(struct hpsb_host *host, enum devctl_cmd cmd, int arg)
 {
 	struct ti_ohci *ohci = host->hostdata;
@@ -953,6 +956,7 @@ static int ohci_devctl(struct hpsb_host 
 		default:
 			retval = -1;
 		}
+		interruptible_sleep_on_timeout(&reset_wait_queue, 0.2 * HZ);
 		break;
 
 	case GET_CYCLE_COUNTER:

----Next_Part(Mon_Dec_13_08:26:57_2004_712)----



