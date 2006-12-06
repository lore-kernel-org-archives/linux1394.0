Message-ID: <457678F8.5080503@s5r6.in-berlin.de>
Date: Wed, 06 Dec 2006 09:02:00 +0100
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [ANNOUNCE] New firewire stack
References: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>
In-Reply-To: <200612060034.kB60YnPE000349@turbo.physics.adelaide.edu.au>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jonathan Woithe <jwoithe@localhost>
Cc: krh@bitplanet.net, mhaenel@baumeroptronic.de, linux1394-devel@lists.sourceforge.net

Jonathan Woithe wrote:
...
> as a freebob
> developer I would like to add my voice to those emphasising that it is IMHO
> important that libraw1394 be ported to the new stack early OR that a "nearly
> compatible" library takes its place.
...

Let's make one thing clear here. The kernel may internally change
radically, but its userspace ABIs must not change in incompatible ways.
Not during the lifetime of what is called Linux 2.6.

(Unless an ABI is a security risk, doesn't work, or isn't used. Even our
wish to remove the dv1394 ABI is hard to justify; what speaks for it are
the alternative that exists today with libiec61883 et al and will
hopefully lead to the dv1394 ABI going less and less used.)

Libraw1394 must stay ABI compatible, and this is the responsibility of
the kernel driver developers.

Video1394 is another matter. If ABI compatibility or at least API
compatibility can be maintained at the level of libdc1394, video1394's
ABI could be replaced by a new one, in my uninformed opinion.
-- 
Stefan Richter
-=====-=-==- ==-- --==-
http://arcgraph.de/sr/



