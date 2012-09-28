Message-ID: <5065BA64.8000107@redhat.com>
Date: Fri, 28 Sep 2012 07:55:32 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: enabling a target with no luns
References: <5016F62B.8020004@redhat.com> <20120928110305.73c21ab0@stein>
In-Reply-To: <20120928110305.73c21ab0@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, target-devel@vger.kernel.org

On 09/28/2012 02:03 AM, Stefan Richter wrote:
> On Jul 30 Andy Grover wrote:
>> rtslib enables TPGs when they are created (before luns have been added),
>> and thus triggers this -EINVAL. Is this check strictly necessary for sbp?
> 
> Has this been resolved in the meantime?
> 
> According to the SBP-2 and SBP-3 specs, there has to be at least one
> logical unit.  So, if it is desirable to establish target instances
> without having a logical unit during the entire lifetime, then the
> implementation would have to keep this target invisible to the external
> bus for as long as there is no logical unit.  There should be no SBP-2/
> SBP-3 unit directory in the 1394 Configuration ROM without at least one
> logical unit entry.

Yes, resolved. It's just a difference of the SBP fabric that can cope with.

Regards -- Andy



