Content-class: urn:content-classes:message
MIME-Version: 1.0
Subject: Libiec61883 seg fault
Message-ID: <4AFF08648F84D148980B76B49C334333185934@dlee05.ent.ti.com>
From: "Curran, Dominic" <dcurran@ti.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Jun  1 16:16:01 2005
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 Development <linux1394-devel@lists.sourceforge.net>

Hi

I'm having some problems getting one of the libiec61883 examples to
work.

plugreport works OK, but when I try test-mpeg2 then I get a seg fault.
The commmand line I use is this:

# test-mpeg2 -r1 > out.ts

So I tried to debug it using gdb, but then GDB says its "not in
executable format: File format not recognized".  Why does it say this ?

GDB has the same file format complaint about the 'plugreport' example
but that executes OK.

I am trying to capture video from a Panasonic DVHS.

My kernel is 2.6.11.10.
I am using libiec61883 1.0.0  &  libraw1394 1.2.0.

Thanks
dom



