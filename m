Message-ID: <d120d5000703270830i4859ad47te8130e05bb8fc1af@mail.gmail.com>
Date: Tue, 27 Mar 2007 11:30:32 -0400
From: "Dmitry Torokhov" <dmitry.torokhov@gmail.com>
Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
In-Reply-To: <1175008414.5023.86.camel@lov.localdomain>
MIME-Version: 1.0
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
	<d120d5000703270752l4e42fc74k98f92083281e594a@mail.gmail.com>
	<1175008414.5023.86.camel@lov.localdomain>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kay Sievers <kay.sievers@vrfy.org>
Cc: =?ISO-8859-1?Q?Kristian_H=F8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
> On Tue, 2007-03-27 at 10:52 -0400, Dmitry Torokhov wrote:
> > On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
>
> > > Right, implementing this open-coded object-model is pretty ugly
> > > sometimes, but I wouldn't call it awkward. It seems to make sense for
> > > other subsystems to have the structure like that. "input" wants to add
> > > groups of attributes to the device depending on the device capabilities.
>
> > No, there is no dependance. The list of attributes in core input
> > devices in static, it is just historically it is split in several
> > groups (id, capabilities, etc).
>
> So, does this mean we should get rid of the array of attribute groups
> and you join all your attributes?
>
> > Unfortunatley I have to use
> > device_type because it was decided that it is better to mix
> > heterogeneous objects into a single class instead of having deep class
> > trees.
>
> I don't remember such a decision. I think we decided, that we don't go
> for stacking of class-devices in the /sys/class tree, as userspace was
> not prepared for that.

And so we mix everything in one class. Block devices and partitions,
core input devices, mice and joysticks.

>
> If I remember correctly, we only decided not to fake the SUBSYSTEM of an
> additional "input_device" class to "input", right?
>

Right now SUBSYSTEM == CLASS. If you have nested classes then upmost
class would define a subsystem and inner classes woudl be just classes
of that subsystem. There is no faking.

> But the input_device-devices could have been in it's own class, if we
> would have accepted, that the users needed to add a udev-rule or a
> hotplug-symlink, for such a change, right?
>

What I was saying is that best way to describe the logical hierarchy
is the following:

sys/class/input/
                       devices/
                                  input0
                                  input1
                       interfaces/
                                  mouse0
                                  mouse1...

sys/class/block/
                       devices/
                       partitions/


This would ensure that all objects in an class are similar and they
have the same interfaces and same set of core attributes. The above
woudl definitely require changes to udev/HAL but what we have now also
required changes to udev/HAL so userspace incompatibilities should not
have been an argument against my proposal.

-- 
Dmitry



