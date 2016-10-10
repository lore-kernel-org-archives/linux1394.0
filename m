MIME-Version: 1.0
In-Reply-To: <20161009184504.66ed9209@kant>
References: <1474361953-2822-1-git-send-email-matwey.kornilov@gmail.com>
	<20161009184504.66ed9209@kant>
From: "Matwey V. Kornilov" <matwey.kornilov@gmail.com>
Date: Mon, 10 Oct 2016 15:40:15 +0300
Message-ID: <CAJs94EZ0hedoFHbeoDni5xrKhJrSt0QUD7NNrAqCTNhTBrCx6g@mail.gmail.com>
Subject: Re: LSI FW643 isochronous hang
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: libdc1394-devel@lists.sourceforge.net, linux1394-devel@lists.sourceforge.net

2016-10-09 19:45 GMT+03:00 Stefan Richter <stefanr@s5r6.in-berlin.de>:
> On Sep 20 matwey.kornilov@gmail.com wrote:
>> I am running Prosilica GE650 firewire IIDC camera (at S400)
>
> Isn't the GE650 a GigE model rather than a FireWire model?
>

Yes, it is EC650, sorry.

>> with Lex M643A LSI FW643 based MiniPCIe firewire host controller
>> (http://www.lex.com.tw/cn/products/M643A.html):
>>
>> 03:00.0 0c00: 11c1:5901 (rev 08) (prog-if 10 [OHCI])
> [...]
>> I use linux kernel 4.1.27 and libdc1394 2.2.3
>>
>> Sometimes the camera hangs on isochronous transmission as the following:
>>
>> examples/grab_gray_image.c from libdc1394 hangs at
>>
>>     err=dc1394_capture_dequeue(camera, DC1394_CAPTURE_POLICY_WAIT, &frame);
>>
>> which in its turn hangs in dc1394_juju_capture_dequeue from dc1394/juju/capture.c at line
>>
>>     err = poll(fds, 1, (policy == DC1394_CAPTURE_POLICY_POLL) ? 0 : -1);
>>
>> I've found using /proc/interrupt, that no interrupts happen during this wait.
>> I've also found using /sys/kernel/debug/trace that there are no any
>> calls of iso_callback() function from firewire/core-cdev.c
>
> Hmm, fundamentally this could be due to a fault of the camera, of the
> controller, or of the application.  I have not yet looked at
> grab_gray_image in order to understand what it does precisely.
> Also, I do not remember whether there have been reports similar to yours
> before.
>
> I don't have extensive experience with IIDC hardware and applications
> myself.  There are two applications which I have occasionally used with
> very long runtimes and on FW643 rev 07 and 08:  Audio I/O with jackd +
> libffado + libraw1394 + different audio devices, and video reception with
> kaffeine + firedtv + a cable TV box.  I never had problems with audio I/O
> on FW643 controllers, quite in contrast to some other controllers.  Video
> reception from the cable TV box sometimes broke off after longer sessions
> (multiple days), but it is impossible for me to say whether this was
> caused by the settop box losing signal or by the controller, and I don't
> actually remember whether this happened on an FW643 controller or a
> different one.
>
> I now started IIDC capture sessions using two Coriander instances, one
> driving an Apple iSight on an FW643 rev 07 and the other driving a
> Unibrain Fire-i on an FW643 rev 08.  I am curious to see whether this will
> run continuously for one or two weeks or so.
>
>> I've been using this particular Prosilica camera for a ten years with
>> other VIA-based host controller~(unfortunately I had to migrate to new
>> host hardware) and never seen similar behaviour. The issue I described
>> happened twice during past half a year.
>
> Did you have only a few sessions with this camera--controller--software
> combination, or or was it more along the line of 24/7 usage?

I have single camera-controller link, iso transfer is started many
times, each session is close to five minutes.
Sessions are performed one after one with relatively small pauses.

>
>> At the first occurrence, dc1394_reset_bus helped. At the second
>> occurrence, only hardware camera unplugging/plugging helped, problem
>> persisted even with system reboot. Also, if grab_gray_image application
>> is killed and started again, then any NON-isochronous transmission still
>> works fine.
>
> The second occasion when you needed to plug the camera out and in again
> for recovery makes it sound like a problem at the camera itself, not at
> the controller or capture software.
>
>> It would be great if you could give me a piece of advice how could I
>> debug and/or fix this issue.
>
> If you could reproduce the problem easily and had a second computer with
> FireWire controller (or same computer with a second controller) connected
> to the same bus during a failing capture session, that second controller
> could be used to check whether the camera continues to transmit
> isochronous packets, or has stopped transmitting.

Do I understand correctly, that I need to plug cable between two
FireWire controllers? Is there an application like tcpdump to dump and
decode all traffic?

> --
> Stefan Richter
> -======----- =-=- -=--=
> http://arcgraph.de/sr/



-- 
With best regards,
Matwey V. Kornilov
http://blog.matwey.name
xmpp://0x2207@jabber.ru



