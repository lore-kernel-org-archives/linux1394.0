Message-ID: <24314.64.6.108.100.1100021113.squirrel@www.dennedy.org>
Subject: Re: multiple cameras on  firewire
From: <dan@dennedy.org>
In-Reply-To: <41908FB7.50803@adelphia.net>
References: <41908FB7.50803@adelphia.net>
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov  9 09:26:01 2004
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: calebh@adelphia.net
Cc: linux1394-devel@lists.sourceforge.net

> I want to set up a linux box with three cameras to capture
> simultaneously in to  one application.  I have to build a  system from

What does the app do with the video images: encode, analyse, process, or
save it to disk? The reason is because the CPU or storage access overhead
in these tasks can be an issue.
> From your experiences,   could you  please give your opinion as to:
>
> - A/The reliable linux distro/kernel  to use.

Trying to start a flamewar? ;-)
For ieee1394, a late model kernel 2.4 is generally most stable. It seems
most trouble with kernel 2.6 is more related to sbp2 (storage) than video,
however. No comment on distro as I dont think it has much relevance here.
> - How does firewire compare to the other video capture interfaces like
> those used by Coreco?  Are there advantages to the latter?

I dunno Coreco. The disadvantage might then be lack of existing software
interfaces from existing open source code.
> - In a nutshell, what are the salient differences between  DV and IIDC
> cameras?

DV is non-temporal, intra-frame compressed NTSC or PAL (there are new HD
formats too). Compression is pretty low (~5:1), but also uses 4:1:1 or
4:2:0 chroma subsampling for analog compression unless you use one of the
"Pro" variants for which there is little to none open source software
support AFAIK.IIDC does all sorts of resolutions and framerates depending upon model,
and it is uncompressed.DV supports audio with very tight sync due to interleaving in the
bitstream. IIDC does not provide audio.
> - What are reliable and well supported cameras (DV or IIDC).

Just about any. See the compatbility list on linux1394.org.

> - What are reliable and well supported firewire cards.

Just about any OHCI compliant.

> - Is it easier to grab simultaneously from multiple cameras if I use a
> card per camera?

DV is essentially limited to 2 streams per "card" (actually bus) because
it tends to run at a 100mbps data rate instead of the typical 400.
However, I learned the Canopus ADVC-500 has a dip switch to maybe switch
it to 200 or 400 (I have not looked at this from the 1394 bus perspective
yet, where it really matters.) For IIDC, you are limited to expected
bandwidth constraints based upon a slightly less than 400mbps data rate.
You can also step up to 1394b and/or dual link cards.
> - What are the essential libraries to get?

libdc1394 for IIDC and libiec61883 for DV.

> - What are some useful additional libraries to get

For DV, ffmpeg and libdv provide good DV codecs with ffmpeg being slightly
better (speed and quality).
> - Where gan I get lots of example code?

Most libs come with examples to get your feet wet. For more advanced stuff
you can wade through the source of Coriander for IIDC and dvgrab or Kino
for DV. For ffmpeg, see its ffmpeg.c and ffplay.c.
> - Where are the best docs/references online, or published for a
> relative  newbie like myself embarking upon such a task?

Heh, docs?! The docs consist of the specifications, the header files and
any comments, the examples source, and the actual implementation source as
a last resort.
> Many thanks in eager anticipation!
>
> I work in digital film effects.  My project is for a personal tech/art
> piece,  but mostly for interest.

Well, be sure to let us know about your project when it is launched. Maybe
even blog about your progress on it.





