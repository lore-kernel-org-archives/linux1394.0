Message-ID: <22173902.1059416140962.JavaMail.www@wwinf0303>
From: berlemont.hauw@wanadoo.fr
Subject: ia64
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jul 28 11:16:19 2003
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi everybody,

I hope my questions won't be too boring for you but for my experience, it's quite difficult. I'm using two quadriprocessors Itanium and I'm trying to make them communicate through the firewire port. For the moment, I'm just trying to test the functionnalities provided by libraw1394. 

I've got two major problems : 

- the first one is quite annoying but doesn't disturb the behaviour of the machines on the whole. Any program based on libraw1394 (even testlibraw) crashs with a Segmentation Fault or an Illegal Instruction at the end. I do not have a least clue to understand what is going on.

Here is the tail of /var/log/messages :

ohci1394_0: Iso xmit context info: header[000102a0 00080000]
                       begin=02000008 00000000 00000000 00000000
                             000102a0 00080000 00000000 00000000
                       end  =183c0008 011cb000 00000000 00000000
ohci1394_0: Waking transmit DMA ctx=0
ohci1394_0: IntEvent: 00000040
ohci1394_0: Packet sent to node 8 tcode=0xA tLabel=0x00 ack=0x11 spd=0 dataLength=0 ctx=0
ohci1394_0: Listening disabled on channel 4
ohci1394_0: Freeing dma_rcv_ctx 0
ohci1394_0: ISO receive legacy context deactivated

...and here is the output of the console : 

...

Illegal instruction
[root@itanium2 testlibraw]# gcc iso_transfert.c -oiso -lraw1394 -lpthread
iso_transfert.c: In function `fonction_envoi':
iso_transfert.c:68: warning: return makes pointer from integer without a cast
[root@itanium2 testlibraw]# ./iso
 Handle acquis
Nombre de generation courant: 1
1 carte(s) trouvees
  nodes sur le bus :  2, nom de la carte: ohci1394
Utilisation de la premiere carte trouvee: 2 noeuds sur le bus, ID locale : 1, IRM 1
Installation du handler iso sur le noeud local
hap1
hap2
Segmentation fault

- I'm also stuck with a problem of isochronous transfer. I manage to send data from a computer to an another but I am not able to realise full duplex communication. Each time, I have crashed the kernel !! If you want I can send you the code but it is unclear (I have tried nearly everything). I hope you won't find this question too simple but I have just begun to program the 1394 port.

Regards.

Alex.



