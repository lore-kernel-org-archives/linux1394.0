Message-ID: <4BEA5C30.5030202@ladisch.de>
Date: Wed, 12 May 2010 09:43:44 +0200
From: Clemens Ladisch <clemens@ladisch.de>
MIME-Version: 1.0
Subject: Re: An API deficiency
References: <20100511161302.GB11700@redhat.com>	<4BE99E10.9090203@s5r6.in-berlin.de>
	<20100511190400.GA17282@redhat.com>
In-Reply-To: <20100511190400.GA17282@redhat.com>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jay Fenlason <fenlason@redhat.com>
Cc: Stefan Richter <stefanr@s5r6.in-berlin.de>, linux1394-devel@lists.sourceforge.net

Jay Fenlason wrote:
> As a user, I'm still annoyed about having to open the device multiple
> times in order to stream data in both directions, and having to close
> and reopen the device in order to change what ISO channel I stream on.

These restrictions are not consequences of the cdev API, so it shouldn't
be to hard to change iso contexts to be managed with struct
client_resource.

Stefan, would you accept such a patch?


Regards,
Clemens



