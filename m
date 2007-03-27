Message-ID: <59ad55d30703270911k72cf4d20ic08fb8b019c428b1@mail.gmail.com>
Date: Tue, 27 Mar 2007 12:11:26 -0400
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
In-Reply-To: <d120d5000703270831sc523766s9f6cc97b8df1c122@mail.gmail.com>
MIME-Version: 1.0
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
	<d120d5000703270752l4e42fc74k98f92083281e594a@mail.gmail.com>
	<1175008414.5023.86.camel@lov.localdomain>
	<d120d5000703270831sc523766s9f6cc97b8df1c122@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: =?UTF-8?Q?Kristian_H=C3=B8gsberg?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Kay Sievers <kay.sievers@vrfy.org>, Stefan Richter <stefanr@s5r6.in-berlin.de>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

On 3/27/07, Dmitry Torokhov <dmitry.torokhov@gmail.com> wrote:
> On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
> > On Tue, 2007-03-27 at 10:52 -0400, Dmitry Torokhov wrote:
> > > On 3/27/07, Kay Sievers <kay.sievers@vrfy.org> wrote:
> >
> > > > Right, implementing this open-coded object-model is pretty ugly
> > > > sometimes, but I wouldn't call it awkward. It seems to make sense for
> > > > other subsystems to have the structure like that. "input" wants to add
> > > > groups of attributes to the device depending on the device capabilities.
> >
> > > No, there is no dependance. The list of attributes in core input
> > > devices in static, it is just historically it is split in several
> > > groups (id, capabilities, etc).
> >
> > So, does this mean we should get rid of the array of attribute groups
> > and you join all your attributes?
> >
>
> No, why? The attributes are grouped natually, why would you want to
> mix them all together?

I guess that was my objection.  The list of groups just seem like an
extra level of indirection, and if you always add all attributes from
all groups anyway it's not necessary.

Kristian



