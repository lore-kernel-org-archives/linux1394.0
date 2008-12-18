Message-ID: <27dd34e60812172125l3f36626ch3348adeae63f64ff@mail.gmail.com>
Date: Wed, 17 Dec 2008 21:25:53 -0800
From: "Dan Dennedy" <dan@dennedy.org>
Sender: ddennedy@gmail.com
Subject: Re: Iterating the FFADO iso handlers on Juju
In-Reply-To: <20081212002137.GY2348@ltw.loris.tv>
MIME-Version: 1.0
References: <20081210223752.GU2348@ltw.loris.tv>
	<27dd34e60812102018w7b782842gef00ab39bdd840aa@mail.gmail.com>
	<20081211113046.GV2348@ltw.loris.tv>
	<494113C3.4010208@s5r6.in-berlin.de>
	<20081212002137.GY2348@ltw.loris.tv>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Knoth <adi@drcomp.erfurt.thur.de>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net, ffado-devel@lists.sf.net

On Thu, Dec 11, 2008 at 4:21 PM, Adrian Knoth <adi@drcomp.erfurt.thur.de> wrote:
> On Thu, Dec 11, 2008 at 02:21:07PM +0100, Stefan Richter wrote:
>
>> > adi@chopin:~$ grep "^open" juju-strace | grep 24
>> > open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24
>> > open("/dev", O_RDONLY|O_NONBLOCK|O_DIRECTORY|O_CLOEXEC) = 24
>> This is either scan_devices()'s and fw_set_port()'s dir or
>> fw_new_handle's inotify_fd.
>
> First: I was wrong, the lines above do not correspond to what's going
> on.
>
> It's more like this:
>
> [jackd start]
> adi@libraw1394: epoll_fd is 8
> adi@libraw1394: inotify_fd is 11
> adi@libraw1394: epoll_fd is 8
> adi@libraw1394: inotify_fd is 11
> adi@libraw1394: epoll_fd is 8
> adi@libraw1394: inotify_fd is 11
> adi@libraw1394: opened /dev/fw1 as fd 13
> adi@libraw1394: opened /dev/fw0 as fd 14
> adi@libraw1394: local_fd is 14
> adi: m_handle is at fd 8
[...]
> During the last hours, I've never seen an event in ffado. poll returns,
> but the revents are always 0, so no iteration starts.

Having a bit of trouble following all of this. Is it possible ffado is
opening multiple handles - only some of which are for iso - and it is
polling on a handle other than an iso one?

Since I am not sure what else is going wrong, would it be beneficial
to add a raw1394_get_iso_fd() that would return the handle->iso.fd on
firewire, since that has worked for you?

-- 
+-DRD-+



