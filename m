Message-ID: <59ad55d30805220726o2fcb5d84gddb4fa1a7a25c496@mail.gmail.com>
Date: Thu, 22 May 2008 10:26:19 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [patch] firewire: Try #1: add support for ISO resource management
In-Reply-To: <4829D62B.5070205@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <20080513152428.GA6427@redhat.com>
	<7BC6FD9E-B40C-4655-89F6-E8F661FAF809@mit.edu>
	<20080513171528.GA12727@redhat.com>
	<4829D62B.5070205@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, David Moore <dcm@mit.edu>, Jay Fenlason <fenlason@redhat.com>

On Tue, May 13, 2008 at 1:55 PM, Stefan Richter
<stefanr@s5r6.in-berlin.de> wrote:
> I haven't looked at your API and implementation yet, but here is what I
> think it should be like:  A portion of allocated bandwidth or a set of
> allocated channels should be a /resource/ with a unique /handle/.
> (Unique for the opener of the fw_cdev.)
>
> After the opener acquired a resource, it can
>   - be notified when it lost the resource (due to failed
>     auto-reallocation, or if auto-reallocation was not requested...
>     is the latter interesting at all?),
>   - deallocate this resource, i.e. this exact same portion of bandwidth
>     or set of channels,
>   - modify his resource?  I think not.  To modify it, it should IMO be
>     sufficient if the library deallocates the resource and allocates a
>     new one.

I second those suggestions.
Kristian



