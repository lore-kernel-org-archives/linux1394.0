Message-ID: <004e01c44596$c21a4910$0200a8c0@ecksloul>
From: "Thiago Ganzarolli da Silva" <batganza@uol.com.br>
Subject: Fw: VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed plus waking up dma context
MIME-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat May 29 09:06:03 2004
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi,
I am forwarding this here because I think you could better explain the issue
about ohci1394 module trying to use dma even if you don't want it to. My
original message to the linux1394-user list follows ahead.

Making a summary: in a certain machine, kernel 2.4.21, dma seems to work
fine except for the camera, and I can't use video1394 (problem number one).
So I use raw. However, after a while I get something like this: "processing
probaly too slow, waking up dma context" and the transfer freezes (problem
number 2). After that I need to remove the ohci module and insert it again.
The only other strange message I get  from the kernel is "pci resource
lenght of 1000!" after loading ohci.

I know I haven't supplied much debug information, but my main concearn is:
why does the ohci module attempt to do that?
(I bet the question about why dma isn't working for the camera is a more
tricky one).

Best regards,

--Thiago Ganzarolli da Silva
batganza@uol.com.br

----- Original Message ----- 
From: "Thiago Ganzarolli da Silva" <batganza@uol.com.br>
To: <linux1394-user@lists.sourceforge.net>
Sent: Friday, May 28, 2004 11:59 AM
Subject: Re: VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed plus waking up dma
context


> Yes, I have this problem too, and I should have written to this list
before
> asking for information on it, but I delayed it because the video1394 works
> in other machine in my departament.
>
> In my case,  the problem is related to dma. Despite dma works for an IDE
hd
> and even for a firewire Iomega disk, it doesn't seem to be properly
> configured for transfering video. So, in this machine I can use only raw
> transfer.
> Neverthless, this is not all. The main problem I was willing to address in
> this list is: even raw transfer hangs after a while in this target
machine.
> And then, a kernel log msg coming from ohci1394 modules says: "processing
> probaly too slow, waking up dma context".
> Well, trying to understand what it means I was very surprised to realize
> that the code of ohci makes an assumption about the performance of the
> system, and if it's too slow, it tries to wake dma!! Ow, what about in a
> case like mine, where dma isn't working? I was even thinking about
changing
> this in the module source and recompiling it.
>
> I am not at work right now, but I can gather all pertinent information
about
> my system and the camera (a sony that uncompressed YUV video (not dv))
later
> and sent it to the list. At least the kernel version I do remember: 2.4.21
>
> Thanx,
> --------------------------------------------------------------------------
--
> Thiago Ganzarolli da Silva                                 -X-low
> UIN:11765695
> batganza@uol.com.br
> Undergraduate Student of Computer Engineering - Unicamp
> thiuago.silva@ic.unicamp.br
> DRVC -  Division of Computational Robotic and Vision - CenPRA - Brazil
> tgsilva@cenpra.gov.br
> --------------------------------------------------------------------------
--
> -
>
>
> > Message: 6
> > To: linux1394-user@lists.sourceforge.net
> > From: Bertrand HOLVECK <bertrand.holveck@inrialpes.fr>
> > Subject: Re: VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed
> > Date: Thu, 27 May 2004 15:34:01 +0200
> >
> >
> > --Apple-Mail-1--16540965
> > Content-Transfer-Encoding: 7bit
> > Content-Type: text/plain;
> > charset=US-ASCII;
> > format=flowed
> >
> >  >> When I try to use video1394 (In coriander or another program
> >  >> using dc1394) I get the error:
> >   >>
> >   >> VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!
> >   >>
> >   >> Using raw1394 works.
> >   >>
> >   >> I believe I followed the instructions on the linux1394.org
> >   >> web page. Particuarly  I created the video device with:
> >   >>
> >   >> mknod -m 666 /dev/video1394/0 c 171 16
> >   >>
> >   >> To share the major num with raw1394, and told coriander
> >   >> to use this device.
> >   >>
> >   >> I am runing kernel 2.4.20-30.9smp on redhat 9.0
> >   >>
> >   >> the libraw1394 version is 0.10.1, libdc1394 is 9.0.3
> >   >>
> >   >> I did not patch the kernel.
> >   >>
> >   >> lsmod shows the modules
> >   >> video1394              14944   0
> >   >> raw1394                19608   0
> >   >> ohci1394               20904   0  [video1394]
> >   >> ieee1394               52044   0  [video1394 raw1394 ohci1394]
> >   >>
> >   >>
> >   >> Any ideas what I am doing wrong?
> >   >>
> >   >> Thanks
> >   >> Steve Hunt
> >
> >   >I"ve got exactly the same problem.. I"m running the same kernel
> > version too
> >   >(2.4.20-30.9smp RH 9.0), with same libdc version. I created the
> > device just
> >   >like you did. I"m stuck.
> >
> >   >Could it be linked to this specific distri / kernel version? It
wasn"t
> >   >working neither with (2.4.20-28.9smp) for me.
> >
> > Hi,
> >
> > I've exactly the same problem but, more details. In fact it does the
> > same error as yours, but it also does it when I ssh on another computer
> > (on which locally coriander works perfectly) and "remotely" I launch
> > coriander.
> >
> > Any Idea ????
> >
> > Bertrand HOLVECK
> > Research Engineer
> > INRIA - Rhone Alpes - Grenoble - France
> > Email: Bertrand.Holveck@inrialpes.fr
> > Phone: +33 (0) 476 615 494
> > Web: http://www.inrialpes.fr/movi/people/Holveck/
> >
> > --Apple-Mail-1--16540965
> > Content-Transfer-Encoding: 7bit
> > Content-Type: text/enriched;
> > charset=US-ASCII
> >
> > <fontfamily><param>Courier</param><x-tad-bigger>>> When I try to use
> > video1394 (In coriander or another program
> >
> > >> using dc1394) I get the error:
> >
> >  >>
> >
> >  >> VIDEO1394_IOC_LISTEN_CHANNEL ioctl failed!
> >
> >  >>
> >
> >  >> Using raw1394 works.
> >
> >  >>
> >
> >  >> I believe I followed the instructions on the linux1394.org
> >
> >  >> web page. Particuarly  I created the video device with:
> >
> >  >>
> >
> >  >> mknod -m 666 /dev/video1394/0 c 171 16
> >
> >  >>
> >
> >  >> To share the major num with raw1394, and told coriander
> >
> >  >> to use this device.
> >
> >  >>
> >
> >  >> I am runing kernel 2.4.20-30.9smp on redhat 9.0
> >
> >  >>
> >
> >  >> the libraw1394 version is 0.10.1, libdc1394 is 9.0.3
> >
> >  >>
> >
> >  >> I did not patch the kernel.
> >
> >  >>
> >
> >  >> lsmod shows the modules
> >
> >  >> video1394              14944   0
> >
> >  >> raw1394                19608   0
> >
> >  >> ohci1394               20904   0  [video1394]
> >
> >  >> ieee1394               52044   0  [video1394 raw1394 ohci1394]
> >
> >  >>
> >
> >  >>
> >
> >  >> Any ideas what I am doing wrong?
> >
> >  >>
> >
> >  >> Thanks
> >
> >  >> Steve Hunt
> >
> >
> >
> >  >I"ve got exactly the same problem.. I"m running the same kernel
> > version too
> >
> >  >(2.4.20-30.9smp RH 9.0), with same libdc version. I created the
> > device just
> >
> >  >like you did. I"m stuck.
> >
> >
> >
> >  >Could it be linked to this specific distri / kernel version? It
> > wasn"t
> >
> >  >working neither with (2.4.20-28.9smp) for me.
> >
> >
> > Hi,
> >
> >
> > I've exactly the same problem but, more details. In fact it does the
> > same error as yours, but it also does it when I ssh on another
> > computer (on which locally coriander works perfectly) and "remotely" I
> > launch coriander.
> >
> >
> > Any Idea ????
> >
> > </x-tad-bigger></fontfamily>
> >
> > Bertrand HOLVECK
> >
> > Research Engineer
> >
> > INRIA - Rhone Alpes - Grenoble - France
> >
> > Email: Bertrand.Holveck@inrialpes.fr
> >
> > Phone: +33 (0) 476 615 494
> >
> > Web: http://www.inrialpes.fr/movi/people/Holveck/
> >
> >
> > --Apple-Mail-1--16540965--
> >
> >
> >
>
> > _______________________________________________
> > Linux1394-user mailing list
> > Linux1394-user@lists.sourceforge.net
> > https://lists.sourceforge.net/lists/listinfo/linux1394-user
> >
> >
> > End of Linux1394-user Digest
>




