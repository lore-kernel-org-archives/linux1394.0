Subject: Re: Extended Config ROM problem
From: Steve Kinneberg <kberg@pobox.com>
In-Reply-To: <20040601055151.31763.qmail@web21112.mail.yahoo.com>
References: <20040601055151.31763.qmail@web21112.mail.yahoo.com>
Message-Id: <1086157073.3929.23.camel@dell>
Mime-Version: 1.0
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Tue Jun  1 23:19:00 2004
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: "Phani Babu G." <phani_babu_99@yahoo.com>
Cc: linux1394-devel@lists.sourceforge.net

On Mon, 2004-05-31 at 22:51, Phani Babu G. wrote:
> Hi Steve,
>  
> I have tested the latest opensoure revision 1220 for the extended
> config rom issue and it doesn't work as expected. The config rom image
> that is requested consists of a Root Directory and a set of Unit
> Directorys under it. 
>  
> It was observed that the first unit directory consists of mostly
> undefined key's and the rest of the unit directories length
> is zero.  It also conists of Bus-reserved key & Vendor depended key
> values.
>  
> Some times the kernel panics imediately after adding the config rom
> image.
>  
> Any idea why this is happening??

Having looked at this a little more, I'm beginning to think that
csr1212_generate_csr_image() is quite broken when generating images that
include extended rom regions.  Unfortunately, it'll probably take me a
little while to fix it up.

Thanks for your feedback.

-- 
Steve Kinneberg




