Message-ID: <401CFA6A.3020105@informatik.uni-bremen.de>
From: Arne Caspari <arnem@informatik.uni-bremen.de>
Reply-To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>
MIME-Version: 1.0
Subject: Re: raw1394 bandwidth allocation
References: <200402011244.i11CiK6k005569@einhorn.in-berlin.de>
In-Reply-To: <200402011244.i11CiK6k005569@einhorn.in-berlin.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sun Feb  1 05:13:05 2004
Content-Type: text/plain; charset="ISO-8859-1"; format=flowed
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Linux 1394 devel list <linux1394-devel@lists.sourceforge.net>

Stefan Richter wrote:
> Why should he know what suspension of a process is and how to
> accomplish it?

Simple: He writes a console application and presses Ctrl-Z.


> The question is, how much knowledge about the application's
> desired policy is required to decide about "automatic" re-
> allocation of bandwith (more precisely, re-allocation by the
> kernel instead of a user space lib)? If there is little extra
> kernel complexity involved *and* if application-specific policy
> is still controlled outside of the kernel, nothing speaks against
> this functionality in the kernel as far as I understand.


Applications memory is freed if the app crashes/terminates/... in either
way, isn=B4t it?

There is no knowledge about the protocol or whatever needed. raw1394
allocates the amount of bandwidth and the channel on the applications
request. It makes sure that this BW is allocated until the application
frees it or until the app is gone. Especially it makes sure that the
bandwidth remains allocated among bus resets. I think this code has to
go into the kernel, as user-space code can not achieve this.


  -Arne




