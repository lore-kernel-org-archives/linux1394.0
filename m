content-class: urn:content-classes:message
Subject: System load on isochronous traffic
MIME-Version: 1.0
Message-ID: <5586DDC4D6DEF04CA34515FCDA8B718CCCFD@ntexchange.fillfactory.com>
From: "Pieter Willems" <Pieter.Willems@FillFactory.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Jun 16 00:01:17 2003
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux1394 Devel <linux1394-devel@lists.sourceforge.net>

Hello,

I have a question concerning the isochronous transfer as I use it in my
sample of code below:

main
{...

	retval=3Draw1394_iso_xmit_init(handle,
my_iso_xmit_handler,2000,3072,63,RAW1394_ISO_SPEED_400,-1);
	retval=3Draw1394_iso_xmit_start(handle,-1,0);

...}

static enum raw1394_iso_disposition my_iso_xmit_handler (raw1394handle_t
handle,
                                                          unsigned char
*data,
                                                          uint32_t *len,
                                                          unsigned char
*tag,
                                                          unsigned
char*sy,
                                                          int32_t cycle,
                                                          uint32_t
dropped)
{
  sprintf(data, "testing, packet nr: %8u\n", count++);
  *len =3D 3072;
  *tag =3D 1;
  *sy =3D 0;
  if (dropped) printf("dropped packets!\n");
  return 0;
}


When I try to send isochronous packets with a length of 4096, a lot of
them get dropped or it doesn't work at all. When I use a length of ie
3072 it works perfectly. I saw that the bigger the packet length gets,
the higher the load of my system is, so maybe 4096 is to big for my
rather old system. Knowing all this, I suppose that the libraw makes a
copy from the user buffer to the kernel buffer. Isn't there a way that I
can realy use DMA because I don't want to use the kernel buffer. In
other words, I don't want the size of the buffer to have any influence
on the load of my system. I think that this should be possible if real
DMA is used. Or am I completely wrong here. If you have any ideas on how
to do this, please let me know.

Thanks already!

Pieter=20



