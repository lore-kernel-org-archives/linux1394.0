Message-Id: <s034914b.005@EMAIL>
From: "Chinmay Prasad Mishra" <mishracp@myw.ltindia.com>
Subject: Big endian + hardware design
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Feb 18 21:10:02 2004
Content-Type: text/plain; charset="US-ASCII"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

The last msg I sent was not delivered because the size was big therefore i =
am resending it without the file attachment..
Hi all,
       I am a hardware engineer and i am trying to interface an IBM PowerPC=
 PPC405EP to an Intel Strata flash. I have some endian problems. I saw the =
mails in the group but still have some doubt. For my processor D0 is the MS=
B and D15 is the LSB. For my flash D0 is the LSB and D15 is the MSB. Theref=
ore i am connecting D0 of PPC to D15 of flash and D15 of PPC to D0 of flash=
. I think this is correct but my customer is not quite sure about it. He ha=
s sent another design in which the processor and the flash interface was do=
ne with byte lane reversal. There is one more thing, like for programming t=
he flash device an 8-bit command needs to be given and it should be on D[7:=
0] of the flash device. My customer is expecting a problem with this but i =
dont find any issues. Can you people throw some light on this topic.=20
Regards,
Chinmay Mishra,
Design Engineer,
India.




