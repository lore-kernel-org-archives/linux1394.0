Message-Id: <200301020820.h028Kkl00025@webmail0-2.hinet.net>
Content-Type: multipart/mixed; boundary="----------=_1041495646-23-0"
Content-Transfer-Encoding: binary
MIME-Version: 1.0
From: hardy.weng@msa.hinet.net
Subject: sbp2 with arm
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Jan  2 00:27:32 2003
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: 

This is a multi-part message in MIME format...

------------=_1041495646-23-0
Content-Type: text/plain; charset="utf-8"
Content-Disposition: inline


Hi all,

   sbp2 have a bug with arm, I cann't compiling kernel(2.4.19/20 and big-endian).
I got some message.

  sbp2.c: In function `sbp2util_allocate_write_request_packet':
  sbp2.c:806: warning: implicit declaration of function        hpsb_add_packet_complete_task'
  sbp2.c: In function `sbp2_create_command_orb':
  sbp2.c:2156: structure has no member named `offset'

and in struct scatterlist has not the member named 'offset' in arm.

have anyone can help me?

thanks a lot
------------=_1041495646-23-0--




