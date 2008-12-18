Message-ID: <494A5F34.7090300@mpifr-bonn.mpg.de>
Date: Thu, 18 Dec 2008 15:33:24 +0100
From: en <en@mpifr-bonn.mpg.de>
MIME-Version: 1.0
Subject: Two applications steal their isoc packets from each other
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello

Recently, I detected an unattractive behavior when
receiving data from an isochronous channel. I'm
using Debian (Etch and Lenny), OHCI 1.1, and I
guess it's the old stack.

One member on the bus broadcasts data using
isochronous transmission. My application receives
this data using libraw1394. So far so good. However,
if I start another instance of my application on the
same computer, the two steal their isoc packets from
each other; that is, an isoc packet goes either to
the first or to the second application, but not to
both.

This is the case when I use raw1394_iso_recv_init()
and raw1394_iso_recv_start() to initiate isochronous
reception.

Things are fine when I use the deprecated methods
raw1394_set_iso_handler() and raw1394_start_iso_rcv().
All isoc packets are broadcast to both applications
when I use these deprecated functions.

My questions now:
Is this behavior known and tolerated? Will the new
stack handle this better so that there can be multiple
applications on the same machine reading from the same
isochronous channel at the same time?

Any help would be nice.

eddy

-- 
Edmund Nussbaum
Max-Planck-Institut fuer Radioastronomie
Auf dem Huegel 69
53121 Bonn
Germany



