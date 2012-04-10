Message-ID: <4F847673.6050709@free-h.org>
Date: Tue, 10 Apr 2012 20:05:39 +0200
From: Anael <anael@free-h.org>
MIME-Version: 1.0
Subject: Re: firewire_ohci : Register access failure - please notify
	linux1394-devel@lists.sf.net
References: <4F7ACD74.8000206@free-h.org> <20120406094945.3458772d@stein>
	<CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
In-Reply-To: <CACVXFVPT1hq8OJVUNtzYwnTq-p-eefSs5_qMj4sfSSrxgAT=1w@mail.gmail.com>
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sf.net>
To: Ming Lei <ming.lei@canonical.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sf.net

Le 10/04/2012 03:26, Ming Lei a =E9crit :
> On Fri, Apr 6, 2012 at 3:49 PM, Stefan Richter
> <stefanr@s5r6.in-berlin.de>  wrote:
>> On Apr 03 Anael wrote:
>>> I use Ubuntu 10.10 on a laptop dell latitude e5520.
>>> When I take to hibernate the computer, and then I reboot it, appears an
>>> error :
>>>> firewire_ohci : Register access failure - please notify
>>>> linux1394-devel@lists.sf.net
>>> uname -a  :
>>>> Linux Anael-Ubuntu-IUT 3.0.0-17-generic-pae #30-Ubuntu SMP Thu Mar 8
>>>> 17:53:35 UTC 2012 i686 i686 i386 GNU/Linux
>>> I attach to the email a cat of the syslog on the reboot time of the
>>> machine (going out of hibernation).
>>>
>>> What could I do in order to help you to debug this problem ?
>> Thank you for the report.  There were also some other in the recent past,
>> and for some this "register access failure" condition coincided with ---
>> or caused --- inability to resume from PM suspend or a kernel crash.
>>
>> A few days agou I posted a kernel patch a few days ago which extents
>> detection of this condition and adds error handling for it where possibl=
e:
>> http://marc.info/?t=3D133332135700002
>> But the patch has not been tested yet with an affected controller since I
>> don't have one of the primarily affected ones.
>>
>> Since you are using Ubuntu, perhaps Ming Lei could give you directions h=
ow
>> to apply the patch or where to get a kernel with the patch so that you
> If you'd like to test stefan's patch by yourself, you can clone the ubuntu
> kernel tree via the below link:
>
> http://kernel.ubuntu.com/git?p=3Dubuntu/ubuntu-precise.git;a=3Dsummary
>
> and apply the patch, then build kernel package and install/test it.
>
> If you have difficulty to build kernel, I can build the ubuntu kernel ima=
ge
> with the patch and share the image with you. If you need it, please let me
> know.
>
>> could test it.  Would be good if you could find out for us whether the
>> patch gets your laptop working without that failure throughout multiple
>> suspend--resume cycles.
>
> Thanks,
> --
> Ming Lei

Hi Ming, Stefan, the list

Thank you for the update.
I was able to clone the git repository for the kernel (following=20
https://wiki.ubuntu.com/Kernel/Dev/KernelGitGuide?action=3Dshow&redirect=3D=
KernelTeam%2FKernelGitGuide=20
).
But now, i'm unable to apply correctly the diff file.

I try to make a patch with Marc's code, but I sure I made mistake.

So, I prefer not to try to compile my own home (breaked) kernel.

If anyone is able to provide me a guideline to apply the patch or an=20
help in order to test the kernel with Marc's patch, it should be=20
appreciate !

Regards,
Anael

