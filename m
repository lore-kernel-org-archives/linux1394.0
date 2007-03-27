Message-ID: <46091B6B.8080602@s5r6.in-berlin.de>
Date: Tue, 27 Mar 2007 15:26:03 +0200
From: Stefan Richter <stefanr@s5r6.in-berlin.de>
MIME-Version: 1.0
Subject: Re: [PATCH] firewire: Don't use device_type 'attrs' attribute list
	field.
References: <11749505221030-git-send-email-krh@redhat.com>
	<1174985898.5023.23.camel@lov.localdomain>
In-Reply-To: <1174985898.5023.23.camel@lov.localdomain>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Kay Sievers <kay.sievers@vrfy.org>
Cc: =?UTF-8?B?S3Jpc3RpYW4gSMO4Z3NiZXJn?= <krh@redhat.com>, Greg KH <greg@kroah.com>, Andrew Morton <akpm@linux-foundation.org>, linux1394-devel <linux1394-devel@lists.sourceforge.net>

Kay Sievers wrote:
> On Mon, 2007-03-26 at 19:08 -0400, Kristian Høgsberg wrote:
>> what I really would like to see in the device model
>> is some way to conditionally add attributes.  In the firewire case, a
>> firewire unit (roughly the same as a USB interface), exposes a subset of
>> attributes from a fixed list.  The subset is different from device to
>> device depending on how the vendor implemented it.
> 
> Can't you group your unit-specific attributes to a few groups, and add
> the groups depending on the type of device?
[...]
> You collect all possible attributes in groups, and add the matching ones
> to the array, to be created at device registration:
[...]

FireWire Configuration ROM contents (which is what some of these
attributes are going to reflect) are defined by
    IEEE 1212,
        IEEE 1394,
            trade associations and industry committees,
                vendors.
This leaves us with a certain variety of unit types which are
differently well defined. Also, some attributes are merely optional but
still "nice to have" in sysfs when implemented by a device.

It is therefore difficult and tiresome to define such attribute groups a
priory. But perhaps an 80/20 rule can be applied and a small number of
relevant attribute groups can be identified. Relevant to primary sysfs
users like HAL, that is. (And therefore out of my area of expertise.)
Question is whether the necessary research will be rewarded by the results.
-- 
Stefan Richter
-=====-=-=== --== ==-==
http://arcgraph.de/sr/



