From: Dan Maas <dmaas@maasdigital.com>
Subject: Re: [PATCH] error path in raw1394_new_handle_on_port
Message-ID: <20030407182754.A30764@morpheus>
References: <20030407215547.GA30563@indigita.com>
Mime-Version: 1.0
In-Reply-To: <20030407215547.GA30563@indigita.com>; from radford@indigita.com on Mon, Apr 07, 2003 at 02:55:53PM -0700
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Apr  7 15:29:02 2003
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Jim Radford <radford@indigita.com>
Cc: linux1394-devel@lists.sourceforge.net

* Jim Radford (radford@indigita.com) wrote:
> Your recently added raw1394_new_handle_on_port forgot to cleanup up
> in one error path.

Good catch! I have applied your patch to the repository.

BTW, we haven't forgotten your node manager patches! Your bus reset
backoff patch definitely improves bus reset behavior. I have not
applied it yet because it masks (but does not eliminate) crashes
caused by a still-unknown bug in nodemgr. I'd prefer to keep your
patch out until this crash is fixed, since the old bus reset behavior
provokes the bug more readily and will make it easier to locate the
problem.

Regards,
Dan




