From: Jody McIntyre <scjody@modernduck.com>
Subject: Re: [PATCH] output number of send/recv contexts
Message-ID: <20051107215655.GV14318@conscoop.ottawa.on.ca>
References: <b67e5e64ce71dd93433ff9688f384ce4@pocketinet.com> <20050707005842.GF28181@phunnypharm.org> <42ee9fc83c4f60a3754dcb6970410f4e@pocketinet.com>
Mime-Version: 1.0
In-Reply-To: <42ee9fc83c4f60a3754dcb6970410f4e@pocketinet.com>
Sender: linux1394-devel-admin@lists.sourceforge.net
Date: Mon Nov  7 13:57:58 2005
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: Travis Griggs <tgriggs@pocketinet.com>
Cc: Linux1394-Devel <linux1394-devel@lists.sourceforge.net>

On Thu, Jul 07, 2005 at 12:02:47AM -0700, Travis Griggs wrote:
> [...]
> Index: ohci1394.c
> ===================================================================
> --- ohci1394.c	(revision 1294)
> +++ ohci1394.c	(working copy)

Looks good, but it needs a patch explanation suitable for kernel
changelogs, plus a Signed-off-by: line.  See
Documentation/SubmittingPatches about these.

Please add those and repost, and I will commit this patch.

Thanks,
Jody



