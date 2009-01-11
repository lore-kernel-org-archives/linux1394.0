Subject: Re: [PATCH 01/11] firewire: cdev: reference-count client instances
From: David Moore <dcm@MIT.EDU>
In-Reply-To: <tkrat.8de770712ed54822@s5r6.in-berlin.de>
References: <tkrat.3905b2754a8fc519@s5r6.in-berlin.de>
	<tkrat.8de770712ed54822@s5r6.in-berlin.de>
Date: Sun, 11 Jan 2009 12:31:18 -0800
Message-Id: <1231705878.3538.77.camel@localhost.localdomain>
Mime-Version: 1.0
Reply-To: dcm@acm.org
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sun, 2009-01-04 at 16:24 +0100, Stefan Richter wrote:
> The lifetime of struct client instances must be longer than the lifetime
> of any client resource.
> 
> This fixes a possible race between fw_device_op_release and transaction
> completions.  It also prepares for new ioctls for isochronous resource
> management which will involve delayed processing of client resources.
> 
> Signed-off-by: Stefan Richter <stefanr@s5r6.in-berlin.de>

Reviewed-by: David Moore <dcm@acm.org>




