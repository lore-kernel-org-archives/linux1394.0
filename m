Message-ID: <59ad55d30702061201j4f31b1fdq512775c39d26af26@mail.gmail.com>
Date: Tue, 6 Feb 2007 15:01:17 -0500
From: "=?UTF-8?Q?Kristian_H=C3=B8gsberg?=" <krh@bitplanet.net>
Sender: hoegsberg@gmail.com
Subject: New juju patch series
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel <linux1394-devel@lists.sourceforge.net>, zaitcev@redhat.com

Hi,

I really should leave the fw-sbp2 driver for now and get the
isochronous receive feature implemented.  However, I ended up chasing
a crasher bug in the storage driver last week and fixed a number of
problems in the process.  Plus Pete Zaitcev pointed out a number of
problems that I've tried to address.

Now let me get that iso receive feature done.  No, really :)

Kristian



