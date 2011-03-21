From: "B.J. Buchalter" <bj@mhlabs.com>
Subject: libraw1394 2.0.7 and FW_CDEV_IOC_ADD_DESCRIPTOR 
Date: Mon, 21 Mar 2011 19:17:45 -0400
Message-Id: <A1C83000-AF26-4AF1-9092-4652C18B8FCE@mhlabs.com>
Mime-Version: 1.0 (Apple Message framework v1082)
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net

Hi Folks,

It appears that libraw1394 does not support modifying the local config rom =
when running on top of the JuJu stack via the FW_CDEV_IOC_ADD_DESCRIPTOR  i=
octl.

Is this correct, or am I missing something.

I need this functionality for the project that I am working on; assuming I =
correct, I will add it to libraw1394.=20

It seems like the approach supported for JuJu is very different than the ol=
d stack; I suspect that is why it has not been implemented yet.=20

The old stack allowed a client to grab the local config rom, update it, and=
 then push the update down to the kernel.=20

The new stack provides a different model; clients register config rom unit =
directories via the FW_CDEV_IOC_ADD_DESCRIPTOR. Given that the new ABI does=
 not support the old approach at all, would it be reasonable to simply add =
new API to libraw to support the new approach in the JuJu ABI?

Since I would submit patches for libraw for this, I want to take an approac=
h that is likely to be accepted.

Thanks!

B.J.


