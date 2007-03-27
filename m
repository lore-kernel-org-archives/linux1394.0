Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
From: Kay Sievers <kay.sievers@vrfy.org>
In-Reply-To: <d120d5000703270752l4e42fc74k98f92083281e594a@mail.gmail.com>
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
	<d120d5000703270752l4e42fc74k98f92083281e594a@mail.gmail.com>
Date: Tue, 27 Mar 2007 17:13:34 +0200
Message-Id: <1175008414.5023.86.camel@lov.localdomain>
Mime-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: Kristian =?ISO-8859-1?Q?H=F8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On Tue, 2007-03-27 at 10:52 -0400, Dmitry Torokhov wrote:
> On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:

> > Right, implementing this open-coded object-model is pretty ugly
> > sometimes, but I wouldn't call it awkward. It seems to make sense for
> > other subsystems to have the structure like that. "input" wants to add
> > groups of attributes to the device depending on the device capabilities.

> No, there is no dependance. The list of attributes in core input
> devices in static, it is just historically it is split in several
> groups (id, capabilities, etc).

So, does this mean we should get rid of the array of attribute groups
and you join all your attributes?

> Unfortunatley I have to use
> device_type because it was decided that it is better to mix
> heterogeneous objects into a single class instead of having deep class
> trees.

I don't remember such a decision. I think we decided, that we don't go
for stacking of class-devices in the /sys/class tree, as userspace was
not prepared for that.

If I remember correctly, we only decided not to fake the SUBSYSTEM of an
additional "input_device" class to "input", right?

But the input_device-devices could have been in it's own class, if we
would have accepted, that the users needed to add a udev-rule or a
hotplug-symlink, for such a change, right?

Thanks,
Kay




