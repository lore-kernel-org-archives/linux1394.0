Subject: Re: Minimize the latancy of DVTS
Message-ID: <OF5D9B3EC7.26E2986F-ONC1256CCD.0002F31C@guardianit.se>
From: "Mathias Sundman" <Mathias.Sundman@sungard.se>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Thu Feb 13 16:41:04 2003
Content-type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dan Maas <dmaas@maasdigital.com>
Cc: linux1394-devel@lists.sourceforge.net

> > So, I did an attempt to use the other write-blocking API,
> > which felt much more straight-forward for this application.
> > But, I got stuck on this: How do I know on what cycle the
> > packet will be tranmitted, so I can set the CIP timestamps?
>
> That's the problem with the simple write-blocking API - there is no
> foolproof way for raw1394 to determine the cycle number! In the
> callback API you *always* get a correct cycle number. In the
> write-blocking API it would be possible to get an *approximate* cycle
> number but it wouldn't be accurate enough for DV timestamps.

Okey, maybe I have to go back to that version, but it feels
like I=B4m so close now, so I just have to bother you with
another question!

I managed to get the cycle number by reading directly from
handle->iso_status->xmit_cycle. By using this with the same
rutine as you used in dvout.c for setting the timestamps I
do get a picture on my TV, but it=B4s only stable for a couple
of seconds.

What is diffrent with using this value and transmit with
raw1394_iso_xmit_write() than using the callback API and
the cycle number supplied there?

/Mathias





