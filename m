Message-ID: <500DEE4A.7020804@redhat.com>
Date: Mon, 23 Jul 2012 17:37:30 -0700
From: Andy Grover <agrover@redhat.com>
MIME-Version: 1.0
Subject: Re: finding guids of local fw devices
References: <500DA367.2050303@redhat.com> <20120724020400.5f026290@stein>
In-Reply-To: <20120724020400.5f026290@stein>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Stefan Richter <stefanr@s5r6.in-berlin.de>
Cc: linux1394-devel@lists.sourceforge.net, target-devel <target-devel@vger.kernel.org>

On 07/23/2012 05:04 PM, Stefan Richter wrote:
> On Jul 23 Andy Grover wrote:
>> I'm looking to add sbp support to the target userspace config tools, in
>> the form of an rtslib .spec file[1].

>> How do I filter these properly?
> But there is a patch pending and planned to be released in v3.6-rc1 which
> adds a sysfs attribute that tells whether a node is local or remote.

Great! I'll plan on using this.

Thanks -- Andy



