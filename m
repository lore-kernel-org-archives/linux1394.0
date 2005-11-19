From: Jody McIntyre <scjody@steamballoon.com>
Subject: Re: [2.6 patch] drivers/ieee1394/ieee1394_transactions.c should #include "ieee1394_transactions.h"
Message-ID: <20051120023004.GM4940@conscoop.ottawa.on.ca>
References: <20051119075420.GB16060@stusta.de>
Mime-Version: 1.0
In-Reply-To: <20051119075420.GB16060@stusta.de>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Sat Nov 19 18:36:00 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Adrian Bunk <bunk@stusta.de>
Cc: bcollins@debian.org, linux1394-devel@lists.sourceforge.net, linux-kernel@vger.kernel.org

On Sat, Nov 19, 2005 at 08:54:20AM +0100, Adrian Bunk wrote:
> Every file should #include the headers containing the prototypes for 
> it's global functions.

Applied.

Cheers,
Jody



