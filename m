From: =?iso-8859-1?Q?Carsten_K=FCbler?= <kuebler@ira.uka.de>
Subject: sendiso and ohci hangs.
Message-ID: <JLEJKDDDJJPLMPDKAIMOEEPECAAA.kuebler@ira.uka.de>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Wed Nov 20 08:03:02 2002
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hello,

I try to use iso write with my ohci firewire card.
I dumped an iso stram with dumpiso from a firewire camera.
Then I tried to send this stream again with sendiso.

The first problem is that sendiso has a bug. The variable buffer has to be
an unsigned char array instead of an char array (see send_file_once).
Otherwise lenght becomes sometimes neg. values.


void send_file_once(raw1394handle_t handle, int file)
{
...
        static unsigned char buffer[BUF_SIZE + BUF_OVER];


And it would be fine to see what will be send. I add

...
                        fprintf(stderr, "\rLen: %d  Ch: %d  Tag: %d  Sy:
%d", length, channel, tag, sy);




Now sendiso "works" fine, if I don't call raw1394_iso_write. If I call
raw1394_iso_write linux freeze and I had to reset the computer. I'm not
familar with debugging kernel-modules and I don't know how to find the
error. I use ieee1394 694 and libraw 94.

I also tried the ISOSender and ISOGetter examples from the mailing list.
The output is

ISOSender:
iterate
In handler
iterate

ISOGetter
Iterate
Iterate

--> no iso transmission. isodump receive no iso transmission

how can I use iso transmission?



Carsten Kübler




