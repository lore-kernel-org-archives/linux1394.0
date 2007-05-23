Message-ID: <59ad55d30705230713t638f5019r32519b70aafe9870@mail.gmail.com>
Date: Wed, 23 May 2007 10:13:55 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [Freebob-devel] Fwd: Re: [PATCH] Fix/add raw1394 CONFIG_COMPAT
	code
In-Reply-To: <4654281D.5020402@s5r6.in-berlin.de>
MIME-Version: 1.0
References: <200705222152.04471.dan@dennedy.org> <46540983.6020700@joow.be>
	<46540D62.5000303@s5r6.in-berlin.de> <46542414.3020703@joow.be>
	<4654281D.5020402@s5r6.in-berlin.de>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: freebob-devel@lists.sf.net, linux1394-devel@lists.sourceforge.net, Dan Dennedy <dan@dennedy.org>, Pieter Palmers <pieterp@joow.be>

On 5/23/07, Stefan Richter <stefanr@s5r6.in-berlin.de> wrote:
> (adding Cc: linux1394-devel)
...
> Rather I suggest we aim for
>   - 32bit userland on 64bit kernel will be supported from Linux 2.6.23
>     onwards,
>   - the get-cycle-timer API/ABI as it is available right now in a
>     released kernel and in pre-release libraw1394 + pre-release FFADO
>     will remain 100% compatible.

For juju all that's needed is to convert fw_cdev_iso_packet to a __u32
and add accessor macros, I'll try to get a patch out today.

Kristian



