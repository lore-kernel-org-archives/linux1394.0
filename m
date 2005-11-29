Mime-Version: 1.0 (Apple Message framework v746.2)
References: <CEDAB32C-F6D3-4B3B-AB9A-6A4B0194D1C7@cs.yorku.ca>
Message-Id: <5F27E623-B7E8-42FE-A091-34D1FF64B0A1@cs.yorku.ca>
From: Andrew Hogue <hogue@cs.yorku.ca>
Subject: Fwd: Dropped ISO Packets
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Nov 29 11:32:01 2005
Content-Type: text/plain; charset="ISO-8859-1"; delsp=yes; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Matthias,

> Yes, this is the expected behaviour. I had problems with=20=20
> asynchronous transfer
> where the CPU was in full load (100% doing something else) and in=20=20
> this case
> the internal structure did not drop the packages so it swapped out=20=20
> to disk
> and finally the system hangs for ever. That behaviour would appear=20=20
> if there
> were not such a dropping mechanism in ISO, too. There has always=20=20
> been this
> drop packages. I think it is restricted to  8 * 4 Mbyte.
> First of all, for isochronous transfer there is not guarantee that=20=20
> all packets
> are transmitted correctly. Therefore your software should be able=20=20
> to handle
> this. Second, you could increase the iso-tranmit-buffer-size in=20=20
> raw1394.c.
> And third it seems to be caused by a big interrupt load - change=20=20
> the PCI slot
> (sometimes it may reasign to another interrupt).


Yes, I understand why it would drop the packets, however this causes=20=20
a huge problem for me.
I'm doing research in computer vision and require that the cameras=20=20
record constantly at 30fps for at least 1 hour.  I cannot
have any slow downs or glitches in the image capture.

On my other PC, it works perfectly but it seems to only have this=20=20
problem on my SlimPRO board.  I'm using the onboard firewire (since=20=20
there are no PCI slots on the board) which is why I can't just change=20=20
the PCI slot.

It seems that the VGA controller, one of the uhci usb's and the 1394=20=20
device are all on the same interrupt.

Any ideas as to how to change this?  I've tried using noapic as a=20=20
kernel option, but this breaks other things.

Thanks,

-- Andrew


>
> best regards
> Matthias
> --=20
> _________________________________
>
>  Dipl.-Inf. Matthias H=E4nel
>  Internet: www.baumeroptronic.de
>
>
> -------------------------------------------------------
> This SF.net email is sponsored by: Splunk Inc. Do you grep through=20=20
> log files
> for problems?  Stop!  Download the new AJAX search engine that makes
> searching your log files as easy as surfing the  web.  DOWNLOAD=20=20
> SPLUNK!
> http://ads.osdn.com/?ad_idv37&alloc_id=16865&op=3Dclick
> _______________________________________________
> mailing list linux1394-devel@lists.sourceforge.net
> https://lists.sourceforge.net/lists/listinfo/linux1394-devel

--  Andrew





