Date: Tue, 15 Sep 2026 06:46:48 +0900
From: Takashi Sakamoto <o-takashi@sakamocchi.jp>
Subject: Re: [PATCH 0/5] firewire: ohci: refactor local AT request/response
 handling
Message-ID: <20260914214648.GA211204@sakamocchi.jp>
References: <20260913101356.156420-1-o-takashi@sakamocchi.jp>
MIME-Version: 1.0
In-Reply-To: <20260913101356.156420-1-o-takashi@sakamocchi.jp>
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
List-Id: <linux1394-devel.lists.sourceforge.net>
To: linux1394-devel@lists.sourceforge.net
Cc: linux-kernel@vger.kernel.org

On Sun, Sep 13, 2026 at 07:13:51PM +0900, Takashi Sakamoto wrote:
> This series refactors the handling of asynchronous transactions to the local
> node in the OHCI driver.
> 
> The current implementation has several special cases for transactions to
> the two CSR address ranges on the local node. The code for detecting these
> cases and generating the corresponding response packets is spread across
> conditional and switch statements, making the handling difficult to follow.
> 
> This series first factors out the detection of the CSR address ranges and
> local AT request/response packets. It then simplifies the response handling
> and separates the request and response paths into different helper functions.
> 
> No functional changes are intended.
> 
> 
> Takashi Sakamoto (5):
>   firewire: ohci: use in_range() macro to detect CSR address ranges
>   firewire: ohci: add helper function to detect local AT
>     request/response packets
>   firewire: ohci: refactor multiple calls to fw_fill_response()
>   firewire: ohci: refactor local response packet handling
>   firewire: ohci: refactor handling of local AT request/response packets
> 
>  drivers/firewire/ohci.c | 137 +++++++++++++++++++++++-----------------
>  1 file changed, 78 insertions(+), 59 deletions(-)

Applied to for-next branch.


Regards

Takashi Sakamoto



