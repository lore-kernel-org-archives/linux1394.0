MIME-Version: 1.0
In-Reply-To: <20120406094945.3458772d@stein>
References: <4F7ACD74.8000206@free-h.org>
	<20120406094945.3458772d@stein>
Date: Tue, 10 Apr 2012 09:26:33 +0800
Message-ID: <CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
From: Ming Lei <ming.lei@canonical.com>
Content-Type: text/plain; charset="ISO-8859-1"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sf.net, Anael <anael@free-h.org>

On Fri, Apr 6, 2012 at 3:49 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> On Apr 03 Anael wrote:
>> I use Ubuntu 10.10 on a laptop dell latitude e5520.
>> When I take to hibernate the computer, and then I reboot it, appears an
>> error :
>> > firewire_ohci : Register access failure - please notify
>> > linux1394-devel@lists.sf.net
>>
>> uname -a =A0:
>> > Linux Anael-Ubuntu-IUT 3.0.0-17-generic-pae #30-Ubuntu SMP Thu Mar 8
>> > 17:53:35 UTC 2012 i686 i686 i386 GNU/Linux
>>
>> I attach to the email a cat of the syslog on the reboot time of the
>> machine (going out of hibernation).
>>
>> What could I do in order to help you to debug this problem ?
>
> Thank you for the report. =A0There were also some other in the recent pas=
t,
> and for some this "register access failure" condition coincided with ---
> or caused --- inability to resume from PM suspend or a kernel crash.
>
> A few days agou I posted a kernel patch a few days ago which extents
> detection of this condition and adds error handling for it where possible:
> http://marc.info/?t=3D133332135700002
> But the patch has not been tested yet with an affected controller since I
> don't have one of the primarily affected ones.
>
> Since you are using Ubuntu, perhaps Ming Lei could give you directions how
> to apply the patch or where to get a kernel with the patch so that you

If you'd like to test stefan's patch by yourself, you can clone the ubuntu
kernel tree via the below link:

http://kernel.ubuntu.com/git?p=3Dubuntu/ubuntu-precise.git;a=3Dsummary

and apply the patch, then build kernel package and install/test it.

If you have difficulty to build kernel, I can build the ubuntu kernel image
with the patch and share the image with you. If you need it, please let me
know.

> could test it. =A0Would be good if you could find out for us whether the
> patch gets your laptop working without that failure throughout multiple
> suspend--resume cycles.


Thanks,
--
Ming Lei

