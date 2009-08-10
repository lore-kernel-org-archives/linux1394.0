MIME-Version: 1.0
Sender: hoegsberg@gmail.com
In-Reply-To: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
References: <E3D30CC4-F39D-4193-AA3F-7DBFE6E19D51@mhlabs.com>
Date: Mon, 10 Aug 2009 11:18:39 -0400
Message-ID: <59ad55d30908100818n5a3306a3ud698a4a6c5486b6a@mail.gmail.com>
Subject: Re: Exports in the JuJu stack
From: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@bitplanet.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "B.J. Buchalter" <bj@mhlabs.com>
Cc: linux1394-devel@lists.sourceforge.net

On Fri, Aug 7, 2009 at 2:00 AM, B.J. Buchalter<bj@mhlabs.com> wrote:
> Hi Folks,
>
> It does not seem like the current (2.6.30) implementation of the
> firewire-core exports any access to the isochronous infrastructure to
> other kernel modules, nor does it provide an API for adding units to
> the ConfigRom.

The fw_core_add_descriptor() and fw_core_remove_descriptor() functions
allows you to add immediate keys and unit directories to the root
directory of the config rom.  They are exported API and used by the
core stack and the cdev and net modules and have been part of the
stack API since the beginning.

Kristian



