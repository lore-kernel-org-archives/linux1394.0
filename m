Message-ID: <20030423063939.22691.qmail@webmail36.rediffmail.com>
MIME-Version: 1.0
From: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Reply-To: "Ramanathan  Ramakrishnan" <asm2raja@rediffmail.com>
Subject: Bus reset problem in IP/1394.Linux able to ping  XP 
Content-type: multipart/alternative;
	boundary="Next_1051079979---0-203.199.83.248-22674"
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Apr 23 00:01:13 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: rajamd@india.hp.com

 This is a multipart mime message


--Next_1051079979---0-203.199.83.248-22674
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
MIME-Version: 1.0
Content-Type: text/plain; charset="iso-8859-1"


--Next_1051079979---0-203.199.83.248-22674
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

hi,=0D
  i am working on the eth1394 driver.We are working on some bus reset tests=
.after loading ieee1394.o,ohci1394.o,eth1394.o we connected two linux boxes=
 and pinged one from other.it worked succesfully.then after a few secs remo=
ved the 1394 cable from box which was being pinged.the machine on which pin=
g was executing threw of a message saying "broadcast channel not available =
valid bit not set" and dumped.we tried the same with xp with same results.T=
hen we applied steve kinnebergs reset cleanup patch and did the same and th=
e ping did happen sometimes and sometimes it threw of the previous "broadca=
st channel not available valid bit not set" message and hung but the kernel=
 did not dump.Then we thought that there was some delay required for the bi=
t  setting and we gave a mdelay(1000) before the channel allocation functio=
n is called in the ether1394_tx() function and we connected and we connecte=
d=0D
=0D
 1) a linux box to another linux and started to ping  the other linux box.t=
he ping was successful.then we pulled out the 1394 cable out of the linux b=
ox which was being pinged.after   a few seconds we connected it back to the=
 box.here the problem starts.the first the time we tried connecting back.pi=
nging continued succesfully after a few sec.when we repeated this,we got th=
e following error message=0D
=0D
"Broadcast channel not available.unable to send ip traffic.valid bit not se=
nt.=0D
=0D
attempting to kill tasklet".=0D
=0D
the kernel then dumps saying "unable to reference virtual address at ...."=
=0D
=0D
2) An Linux with and XP.Here when we pull the cable out of the xp which we =
ping from linux and reconnect back.either of the 2 things below happend=0D
    a)the linux system does not throw of any error and the ping  on linux b=
ox says "destination host unreachable"=0D
    b)Or the previous scenario as explained in point 1 happens =0D
=0D
3) when we connected linux1-linux2-xp1-xp2 and pinged a xp from a linux. pu=
lling out a cable itself causes an error message of "broadcast channel not =
available ......." and the linux hanged.=0D
=0D
=0D
Does anybody have any solution to the above problem.help required urgently =
=0D
=0D
Ramanathan.R=0D
Hewlett Packard=0D
Indian Software operations=0D
Bangalore=0D
India=0D
=0D
=0D
PS:- Now a linux box succeeds in pinging an xp box and we will be soon send=
ing out a patch for that.the problem lies in the way xp handles node_vendor=
_id and chip_id fields in the bus info block of config rom.we have to remov=
e the be32_to_cpu() function and swap the indices of  host->csr.rom[] array=
  when calling ether1394_register_limits() function,in ether_reset_priv() f=
unction in eth1394.c file=

--Next_1051079979---0-203.199.83.248-22674--




