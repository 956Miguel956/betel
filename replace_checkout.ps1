$file = "c:\Users\henri\OneDrive\Área de Trabalho\bancosbetel\src\pages\Checkout.jsx"
$lines = Get-Content $file -Encoding UTF8
$start = 376
$newJSX = @"
  return (
    <div className="checkout-page container">
      {/* HEADER DE 3 ETAPAS */}
      <div className="checkout-header-steps">
        <div className={`step-item ${currentStep >= 1 ? 'active' : ''}`} onClick={() => setCurrentStep(1)}>
          <div className="step-circle">1</div>
          <span>Carrinho</span>
        </div>
        <div className="step-line"></div>
        <div className={`step-item ${currentStep >= 2 ? 'active' : ''}`} onClick={() => {
          if(cartItems.length > 0) setCurrentStep(2);
        }}>
          <div className="step-circle">2</div>
          <span>Identificação</span>
        </div>
        <div className="step-line"></div>
        <div className={`step-item ${currentStep >= 3 ? 'active' : ''}`} onClick={() => {
           if(cartItems.length > 0 && formData.name && formData.email && formData.cpf && formData.cep) setCurrentStep(3);
        }}>
          <div className="step-circle">3</div>
          <span>Pagamento</span>
        </div>
      </div>

      <div className="checkout-container">
        {/* COLUNA ESQUERDA (MAIN) */}
        <div className="checkout-form-section">
          
          {/* ETAPA 1: CARRINHO E FRETE */}
          {currentStep === 1 && (
            <div className="checkout-step-content fade-in">
              <h2 style={{ marginBottom: '20px', fontSize: '24px' }}>Meu Carrinho</h2>
              
              {cartItems.length === 0 ? (
                <div style={{ textAlign: 'center', padding: '40px', background: '#f9f9f9', borderRadius: '8px' }}>
                  <ShoppingCart size={48} color="#ccc" style={{ margin: '0 auto 15px' }} />
                  <p style={{ fontSize: '18px', color: '#666' }}>Seu carrinho está vazio.</p>
                  <button onClick={() => window.location.href = '/'} className="btn-primary mt-3">Continuar Comprando</button>
                </div>
              ) : (
                <>
                  <div className="cart-items-list-main" style={{ display: 'flex', flexDirection: 'column', gap: '20px' }}>
                    {cartItems.map((item, idx) => (
                      <div key={idx} style={{ display: 'flex', gap: '15px', padding: '15px', border: '1px solid #eee', borderRadius: '8px', background: '#fff' }}>
                        <div style={{ width: '100px', height: '100px', borderRadius: '8px', overflow: 'hidden', flexShrink: 0, backgroundColor: '#f5f5f5' }}>
                          <img src={getImageUrl(item.image)} alt={item.title} style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
                        </div>
                        <div style={{ flex: 1, display: 'flex', flexDirection: 'column', justifyContent: 'center' }}>
                          <h4 style={{ margin: '0 0 5px 0', fontSize: '16px', color: '#111' }}>{item.title}</h4>
                          <div style={{ fontSize: '13px', color: '#666', display: 'flex', gap: '10px', flexWrap: 'wrap', marginBottom: '10px' }}>
                            {item.dimension && <span>Tam: {item.dimension}</span>}
                            {item.wood && <span>Madeira: {item.wood}</span>}
                            {item.color && item.color !== 'N/A' && <span>Estofado: {item.color}</span>}
                          </div>
                          <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center' }}>
                            <div style={{ display: 'flex', alignItems: 'center', background: '#f8f8f8', border: '1px solid #ddd', borderRadius: '4px' }}>
                              <button type="button" onClick={() => updateQuantity(item.id, item.color, item.wood, item.dimension, item.quantity - 1)} style={{ background: 'transparent', border: 'none', padding: '8px', cursor: 'pointer' }}><Minus size={14}/></button>
                              <span style={{ fontWeight: '600', padding: '0 10px', minWidth: '30px', textAlign: 'center' }}>{item.quantity}</span>
                              <button type="button" onClick={() => updateQuantity(item.id, item.color, item.wood, item.dimension, item.quantity + 1)} style={{ background: 'transparent', border: 'none', padding: '8px', cursor: 'pointer' }}><Plus size={14}/></button>
                            </div>
                            <div style={{ display: 'flex', alignItems: 'center', gap: '15px' }}>
                              <span style={{ fontWeight: '700', fontSize: '16px' }}>{(item.price * item.quantity).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</span>
                              <button type="button" onClick={() => removeFromCart(item.id, item.color, item.wood, item.dimension)} style={{ background: 'transparent', border: 'none', color: '#999', cursor: 'pointer' }}><Trash2 size={18} /></button>
                            </div>
                          </div>
                        </div>
                      </div>
                    ))}
                  </div>

                  <div style={{ display: 'flex', gap: '20px', marginTop: '30px', flexWrap: 'wrap' }}>
                    <div style={{ flex: '1 1 300px', padding: '20px', background: '#f9fafb', borderRadius: '8px', border: '1px solid #eee' }}>
                      <h3 style={{ fontSize: '16px', marginBottom: '15px' }}>Calcular Frete</h3>
                      <ShippingCalculator isCheckout={true} />
                    </div>
                    
                    <div style={{ flex: '1 1 300px', padding: '20px', background: '#f9fafb', borderRadius: '8px', border: '1px solid #eee' }}>
                      <h3 style={{ fontSize: '16px', marginBottom: '15px' }}>Cupom de Desconto</h3>
                      {appliedCoupon ? (
                        <div style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', background: '#dcfce7', padding: '15px', borderRadius: '4px' }}>
                          <span style={{ color: '#166534', fontWeight: 'bold' }}>? {appliedCoupon.code} aplicado!</span>
                          <button onClick={() => setAppliedCoupon(null)} style={{ background: 'transparent', border: 'none', color: '#dc2626', cursor: 'pointer', fontSize: '14px', fontWeight: 'bold' }}>Remover</button>
                        </div>
                      ) : (
                        <div>
                          <div style={{ display: 'flex', gap: '10px' }}>
                            <input type="text" placeholder="Código do cupom" value={couponInput} onChange={e => setCouponInput(e.target.value.toUpperCase())} onKeyDown={e => e.key === 'Enter' && handleApplyCoupon()} style={{ flex: 1, padding: '12px', border: '1px solid #d1d5db', borderRadius: '4px', textTransform: 'uppercase', fontSize: '14px' }} />
                            <button onClick={handleApplyCoupon} disabled={couponLoading || !couponInput} style={{ padding: '0 20px', background: '#111', color: 'white', border: 'none', borderRadius: '4px', cursor: 'pointer', fontWeight: '600' }}>
                              {couponLoading ? <Loader2 size={18} className="animate-spin" /> : 'Aplicar'}
                            </button>
                          </div>
                          {couponError && <div style={{ color: '#dc2626', fontSize: '13px', marginTop: '8px' }}>{couponError}</div>}
                        </div>
                      )}
                    </div>
                  </div>

                  <button 
                    className="btn-primary" 
                    style={{ width: '100%', padding: '18px', fontSize: '18px', marginTop: '30px', borderRadius: '30px', background: '#111' }}
                    onClick={() => setCurrentStep(2)}
                  >
                    Continuar para Identificação
                  </button>
                </>
              )}
            </div>
          )}

          {/* ETAPA 2: IDENTIFICAÇÃO E ENDEREÇO */}
          {currentStep === 2 && (
            <div className="checkout-step-content fade-in">
              <h2 style={{ marginBottom: '20px', fontSize: '24px' }}>Identificação e Entrega</h2>
              
              <div className="checkout-block">
                <form className="mp-form">
                  <div className="form-group">
                    <input type="email" placeholder="E-mail (Para Nota Fiscal)" required value={formData.email} onChange={e => setFormData({...formData, email: e.target.value})} />
                  </div>
                  <div className="form-row">
                    <div className="form-group"><input type="text" placeholder="Nome Completo / Pastor" required value={formData.name} onChange={e => setFormData({...formData, name: e.target.value})} /></div>
                    <div className="form-group"><input type="text" placeholder="CPF" required value={formData.cpf} onChange={e => setFormData({...formData, cpf: e.target.value})} /></div>
                  </div>
                  <div className="form-row">
                    <div className="form-group" style={{ flex: 1.5 }}><input type="text" placeholder="Telefone / WhatsApp" required value={formData.phone} onChange={e => setFormData({...formData, phone: e.target.value})} /></div>
                    <div className="form-group"><input type="text" placeholder="CEP" maxLength="9" required value={formData.cep} onChange={handleCepChange} /></div>
                  </div>
                  <div className="form-row" style={{ marginTop: '15px' }}>
                    <div className="form-group" style={{ flex: 3 }}><input type="text" placeholder="Endereço da Igreja (Rua, Av.)" required value={formData.address} onChange={e => setFormData({...formData, address: e.target.value})} /></div>
                    <div className="form-group"><input type="text" placeholder="Nº" required value={formData.number} onChange={e => setFormData({...formData, number: e.target.value})} /></div>
                  </div>
                  <div className="form-row" style={{ marginTop: '15px' }}>
                    <div className="form-group" style={{ flex: 1.5 }}><input type="text" placeholder="Bairro" required value={formData.bairro} onChange={e => setFormData({...formData, bairro: e.target.value})} /></div>
                    <div className="form-group" style={{ flex: 1.5 }}><input type="text" placeholder="Cidade" required value={formData.city} onChange={e => setFormData({...formData, city: e.target.value})} /></div>
                    <div className="form-group" style={{ flex: 1 }}>
                      <select required value={formData.state} onChange={e => setFormData({...formData, state: e.target.value})} style={{ width: '100%', padding: '12px', border: '1px solid #ddd', borderRadius: '4px', background: '#f5f5f5', fontSize: '14px', outline: 'none' }}>
                        <option value="" disabled>UF</option>
                        {BRAZILIAN_STATES.map(uf => <option key={uf} value={uf}>{uf}</option>)}
                      </select>
                    </div>
                  </div>
                </form>
              </div>

              {validationError && (
                <div style={{ color: '#d32f2f', background: '#ffebee', padding: '12px', borderRadius: '8px', marginBottom: '15px', fontSize: '14.5px', fontWeight: '500', textAlign: 'left', border: '1px solid #ffcdd2' }}>
                  {validationError}
                </div>
              )}

              <div style={{ display: 'flex', gap: '15px', marginTop: '30px' }}>
                <button 
                  style={{ flex: 1, padding: '18px', fontSize: '16px', borderRadius: '30px', background: '#fff', border: '1px solid #ddd', color: '#333', fontWeight: 'bold', cursor: 'pointer' }}
                  onClick={() => setCurrentStep(1)}
                >
                  Voltar
                </button>
                <button 
                  className="btn-primary" 
                  style={{ flex: 2, padding: '18px', fontSize: '18px', borderRadius: '30px', background: '#111' }}
                  onClick={() => {
                    if (!formData.name || !formData.email || !formData.cpf || !formData.number || formData.cep.length < 8) {
                      setValidationError('Por favor, preencha todos os campos obrigatórios corretamente.');
                      return;
                    }
                    setValidationError(null);
                    setCurrentStep(3);
                  }}
                >
                  Ir para Pagamento
                </button>
              </div>
            </div>
          )}

          {/* ETAPA 3: PAGAMENTO E ORDER BUMP */}
          {currentStep === 3 && (
            <div className="checkout-step-content fade-in">
              <h2 style={{ marginBottom: '20px', fontSize: '24px' }}>Pagamento Seguro</h2>
              
              <div className="payment-alert">
                <ShieldCheck size={20} color="var(--ml-green)" />
                <span>Pagamento processado com segurança pelo Mercado Pago.</span>
              </div>
              
              <div className="payment-area">
                {isLoading && (
                  <div className="loading-payment">
                    <Loader2 className="animate-spin" size={32} color="var(--ml-blue)" />
                    <p>Preparando ambiente de pagamento...</p>
                  </div>
                )}

                {error && (
                  <div className="error-message">
                    <p>{error}</p>
                    <p style={{ fontSize: '13px', marginTop: '10px' }}>Você pode finalizar sua compra com atendimento humano prioritário pelo WhatsApp:</p>
                    <button onClick={handleWhatsAppCheckout} className="btn-secondary mt-2" style={{ background: '#25D366', color: '#fff', border: 'none', display: 'inline-flex', alignItems: 'center', justifyContent: 'center' }}>
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48" width="20" height="20" style={{ marginRight: '8px' }}>
                        <circle cx="24" cy="24" r="24" fill="#25d366"/>
                        <path fill="#fff" d="M24 10.5C16.544 10.5 10.5 16.544 10.5 24c0 2.385.636 4.619 1.744 6.555L10.5 37.5l7.168-1.726A13.44 13.44 0 0024 37.5c7.456 0 13.5-6.044 13.5-13.5S31.456 10.5 24 10.5zm0 24.75a11.19 11.19 0 01-5.715-1.565l-.408-.243-4.254 1.025 1.059-4.142-.267-.426A11.19 11.19 0 0112.75 24c0-6.213 5.037-11.25 11.25-11.25S35.25 17.787 35.25 24 30.213 35.25 24 35.25zm6.147-8.434c-.337-.169-1.992-.982-2.302-1.094-.308-.113-.533-.169-.757.169-.225.337-.87 1.094-1.066 1.318-.196.225-.393.253-.73.084-.337-.169-1.423-.524-2.711-1.672-1.002-.893-1.678-1.995-1.875-2.332-.196-.337-.021-.52.148-.688.151-.15.337-.394.506-.59.169-.196.224-.337.337-.562.112-.225.056-.422-.028-.59-.084-.169-.757-1.826-1.037-2.5-.273-.656-.55-.567-.757-.577l-.646-.011c-.225 0-.59.084-.899.422-.31.337-1.178 1.151-1.178 2.808 0 1.657 1.206 3.258 1.375 3.483.169.225 2.374 3.623 5.752 5.08.804.347 1.431.554 1.921.71.807.257 1.542.221 2.123.134.648-.097 1.992-.814 2.274-1.601.281-.787.281-1.461.196-1.601-.084-.141-.308-.225-.645-.394z"/>
                      </svg>
                      Finalizar via WhatsApp
                    </button>
                    <button onClick={handleCheckout} className="btn-secondary mt-2" style={{ marginLeft: '10px' }}>Tentar novamente</button>
                  </div>
                )}

                {preferenceId && !paymentResult && (
                  <div id="wallet-container" style={{ marginTop: '20px' }}>
                    <Payment
                      initialization={{
                        amount: grandTotal,
                        payer: {
                          email: formData.email,
                          firstName: formData.name.split(' ')[0] || '',
                          lastName: formData.name.split(' ').slice(1).join(' ') || '',
                          identification: {
                            type: 'CPF',
                            number: formData.cpf.replace(/\D/g, '')
                          },
                          address: {
                            zipCode: formData.cep.replace(/\D/g, ''),
                            federalUnit: formData.state,
                            city: formData.city,
                            neighborhood: formData.bairro,
                            streetName: formData.address,
                            streetNumber: formData.number,
                          }
                        }
                      }}
                      customization={{
                        paymentMethods: {
                          ticket: "all",
                          bankTransfer: "all",
                          creditCard: "all",
                          debitCard: "all",
                          mercadoPago: "all",
                        },
                      }}
                      onSubmit={async (param) => {
                        const payload = {
                          formData: param.formData,
                          customData: {
                            sessionId,
                            items: cartItems,
                            shippingCost: shippingPrice,
                            payer: {
                              name: formData.name,
                              email: formData.email,
                              phone: formData.phone.replace(/\D/g, ''),
                              cpf: formData.cpf.replace(/\D/g, ''),
                            },
                            address: `${formData.address.split(',')[0]}, ${formData.number} - CEP: ${formData.cep}`
                          }
                        };

                        try {
                          const response = await fetch('/.netlify/functions/process_payment', {
                            method: 'POST',
                            headers: { 'Content-Type': 'application/json' },
                            body: JSON.stringify(payload),
                          });

                          if (!response.ok) {
                            throw new Error(`HTTP ${response.status}`);
                          }

                          const result = await response.json();

                          if (result.error) {
                            setError('Erro ao processar pagamento. Por favor, tente novamente ou finalize via WhatsApp.');
                            throw new Error(result.error);
                          }

                          setPaymentResult(result.id);

                          if (result.status === 'approved') {
                            setTimeout(() => window.location.href = '/sucesso', 3000);
                          }
                        } catch (err) {
                          setError('Não foi possível processar o pagamento. Verifique sua conexão ou finalize via WhatsApp.');
                          throw err;
                        }
                      }}
                      onError={(error) => {
                        console.error('Erro no Payment Brick:', error);
                      }}
                    />
                  </div>
                )}

                {paymentResult && (
                  <div style={{ marginTop: '20px' }}>
                    <StatusScreen 
                      initialization={{ paymentId: paymentResult }} 
                      onReady={() => console.log('Status Screen Ready')}
                      onError={(e) => console.error('Status Screen Error', e)}
                    />
                  </div>
                )}

                {!preferenceId && !isLoading && !error && (
                  <div style={{ textAlign: 'center', marginTop: '20px' }}>
                    <button 
                      onClick={handleCheckout} 
                      className="btn-primary" 
                      style={{ width: '100%', padding: '18px', fontSize: '18px', borderRadius: '30px', background: '#111' }}
                    >
                      Pagar Agora
                    </button>
                    <button 
                      onClick={handleBoletoWhatsApp} 
                      className="btn-secondary mt-2" 
                      style={{ width: '100%', padding: '15px', fontSize: '16px', marginTop: '15px', background: '#25D366', color: '#fff', border: 'none', display: 'flex', alignItems: 'center', justifyContent: 'center', gap: '8px', fontWeight: 'bold', borderRadius: '30px' }}
                    >
                      <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 48 48" width="24" height="24">
                        <circle cx="24" cy="24" r="24" fill="#25d366"/>
                        <path fill="#fff" d="M24 10.5C16.544 10.5 10.5 16.544 10.5 24c0 2.385.636 4.619 1.744 6.555L10.5 37.5l7.168-1.726A13.44 13.44 0 0024 37.5c7.456 0 13.5-6.044 13.5-13.5S31.456 10.5 24 10.5zm0 24.75a11.19 11.19 0 01-5.715-1.565l-.408-.243-4.254 1.025 1.059-4.142-.267-.426A11.19 11.19 0 0112.75 24c0-6.213 5.037-11.25 11.25-11.25S35.25 17.787 35.25 24 30.213 35.25 24 35.25zm6.147-8.434c-.337-.169-1.992-.982-2.302-1.094-.308-.113-.533-.169-.757.169-.225.337-.87 1.094-1.066 1.318-.196.225-.393.253-.73.084-.337-.169-1.423-.524-2.711-1.672-1.002-.893-1.678-1.995-1.875-2.332-.196-.337-.021-.52.148-.688.151-.15.337-.394.506-.59.169-.196.224-.337.337-.562.112-.225.056-.422-.028-.59-.084-.169-.757-1.826-1.037-2.5-.273-.656-.55-.567-.757-.577l-.646-.011c-.225 0-.59.084-.899.422-.31.337-1.178 1.151-1.178 2.808 0 1.657 1.206 3.258 1.375 3.483.169.225 2.374 3.623 5.752 5.08.804.347 1.431.554 1.921.71.807.257 1.542.221 2.123.134.648-.097 1.992-.814 2.274-1.601.281-.787.281-1.461.196-1.601-.084-.141-.308-.225-.645-.394z"/>
                      </svg>
                      Parcelar no Boleto
                    </button>
                    
                    <button 
                      style={{ marginTop: '20px', width: '100%', padding: '15px', fontSize: '15px', borderRadius: '30px', background: 'transparent', border: '1px solid #ccc', color: '#555', cursor: 'pointer' }}
                      onClick={() => setCurrentStep(2)}
                    >
                      Voltar para Identificação
                    </button>
                  </div>
                )}
              </div>

              {/* ORDER BUMP (Ajoelhador) - Aparece apenas na etapa de pagamento */}
              <div className="checkout-block order-bump-box" style={{ 
                background: '#fff9e6', 
                border: '2px dashed #f5a623', 
                borderRadius: '12px', 
                padding: '20px', 
                marginTop: '30px',
                position: 'relative'
              }}>
                <div style={{ position: 'absolute', top: 0, right: 0, background: '#f5a623', color: '#fff', fontSize: '11px', padding: '6px 14px', fontWeight: '800', borderBottomLeftRadius: '12px' }}>OFERTA ESPECIAL</div>
                <div style={{ display: 'flex', gap: '15px', alignItems: 'flex-start' }}>
                  <div style={{ width: '100px', height: '100px', borderRadius: '8px', overflow: 'hidden', flexShrink: 0, border: '1px solid #ddd', background: '#fff' }}>
                    <img src={getImageUrl(bumpProductFull.image)} alt={bumpProductFull.title} style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
                  </div>
                  <div style={{ flex: 1 }}>
                    <h4 style={{ margin: 0, color: '#333', fontSize: '16px' }}>Adicionar {bumpProductFull.title}?</h4>
                    <p style={{ margin: '5px 0', fontSize: '13px', color: '#666' }}>Aproveite o frete agora e leve por apenas <strong>{currentBumpPrice.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</strong>.</p>
                    
                    <div className="bump-variations" style={{ display: 'flex', gap: '10px', marginTop: '10px', flexWrap: 'wrap' }}>
                      {bumpProductFull.dimensions && bumpProductFull.dimensions.length > 0 && (
                        <div className="bump-select-group" style={{ width: '100%' }}>
                          <label style={{ fontSize: '11px', display: 'block', color: '#888' }}>Tamanho:</label>
                          <select 
                            value={bumpDimIdx} 
                            onChange={e => setBumpDimIdx(parseInt(e.target.value))}
                            style={{ padding: '6px', fontSize: '12px', borderRadius: '4px', border: '1px solid #f5a623', width: '100%', background: '#fff' }}
                          >
                            {bumpProductFull.dimensions.map((d, i) => (
                              <option key={i} value={i}>{d.label} - {parseFloat(d.price).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</option>
                            ))}
                          </select>
                        </div>
                      )}

                      <div className="bump-select-group">
                        <label style={{ fontSize: '11px', display: 'block', color: '#888' }}>Madeira:</label>
                        <select 
                          value={bumpWood} 
                          onChange={e => setBumpWood(e.target.value)}
                          style={{ padding: '6px', fontSize: '12px', borderRadius: '4px', border: '1px solid #ddd' }}
                        >
                          {WOOD_OPTIONS.map(w => <option key={w.name} value={w.name}>{w.name}</option>)}
                        </select>
                      </div>
                      {bumpHasColorVariation && (
                        <div className="bump-select-group">
                          <label style={{ fontSize: '11px', display: 'block', color: '#888' }}>Estofado:</label>
                          <select 
                            value={bumpColor} 
                            onChange={e => setBumpColor(e.target.value)}
                            style={{ padding: '6px', fontSize: '12px', borderRadius: '4px', border: '1px solid #ddd' }}
                          >
                            {UPHOLSTERY_COLORS.map(c => <option key={c.name} value={c.name}>{c.name}</option>)}
                          </select>
                        </div>
                      )}
                    </div>

                    <button 
                      onClick={() => {
                        const selectedDim = bumpProductFull.dimensions && bumpProductFull.dimensions[bumpDimIdx];
                        addToCart({
                          ...bumpProductFull,
                          ...currentBumpMeasurements,
                          price: currentBumpPrice,
                          dimension: selectedDim ? selectedDim.label : 'N/A',
                          color: bumpHasColorVariation ? bumpColor : 'N/A',
                          wood: bumpWood
                        }, bumpHasColorVariation ? bumpColor : 'N/A', bumpWood, selectedDim ? selectedDim.label : 'N/A', 1);
                      }}
                      className="btn-primary" 
                      style={{ padding: '10px 20px', fontSize: '13px', marginTop: '15px', background: '#f5a623', border: 'none', width: '100%', borderRadius: '20px' }}
                    >
                      Sim, quero adicionar!
                    </button>
                  </div>
                </div>
              </div>
            </div>
          )}

        </div>

        {/* COLUNA DIREITA (RESUMO DO PEDIDO - FIXA) */}
        <div className="checkout-summary-sidebar">
          <div className="summary-box">
            <h3 style={{ fontSize: '18px', borderBottom: '1px solid #eee', paddingBottom: '15px', marginBottom: '15px' }}>Resumo do Pedido</h3>
            
            <div className="summary-items-mini" style={{ marginBottom: '20px', maxHeight: '300px', overflowY: 'auto' }}>
              {cartItems.map((item, idx) => (
                <div key={idx} style={{ display: 'flex', gap: '10px', marginBottom: '10px' }}>
                  <div style={{ position: 'relative' }}>
                    <div style={{ width: '60px', height: '60px', borderRadius: '8px', overflow: 'hidden', backgroundColor: '#f5f5f5', border: '1px solid #eee' }}>
                      <img src={getImageUrl(item.image)} alt={item.title} style={{ width: '100%', height: '100%', objectFit: 'cover' }} />
                    </div>
                    <div style={{ position: 'absolute', top: '-5px', right: '-5px', background: '#777', color: '#fff', fontSize: '11px', width: '20px', height: '20px', borderRadius: '50%', display: 'flex', alignItems: 'center', justifyContent: 'center', fontWeight: 'bold' }}>
                      {item.quantity}
                    </div>
                  </div>
                  <div style={{ flex: 1, fontSize: '13px' }}>
                    <div style={{ fontWeight: '600', color: '#333', lineHeight: '1.2' }}>{item.title}</div>
                    <div style={{ color: '#777', marginTop: '4px', fontSize: '11px' }}>
                      {item.wood && <span>{item.wood}</span>}
                      {item.color && item.color !== 'N/A' && <span> | {item.color}</span>}
                    </div>
                    <div style={{ fontWeight: '700', marginTop: '4px' }}>{(item.price * item.quantity).toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</div>
                  </div>
                </div>
              ))}
            </div>

            <div className="summary-totals" style={{ borderTop: '1px solid #eee', paddingTop: '15px' }}>
              <div className="total-row" style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '10px', fontSize: '14px', color: '#555' }}>
                <span>Subtotal:</span> 
                <span style={{ fontWeight: '600' }}>{cartTotalAmount.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</span>
              </div>
              <div className="total-row" style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '10px', fontSize: '14px', color: '#555' }}>
                <span>Frete:</span> 
                <span style={{ fontWeight: '600' }}>{shippingPrice === 0 ? <span style={{ color: '#999' }}>A calcular</span> : shippingPrice.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</span>
              </div>
              {appliedCoupon && (
                <div className="total-row" style={{ display: 'flex', justifyContent: 'space-between', marginBottom: '10px', fontSize: '14px', color: '#16a34a' }}>
                  <span>Desconto ({appliedCoupon.code}):</span> 
                  <span style={{ fontWeight: '600' }}>-{discountAmount.toLocaleString('pt-BR', { style: 'currency', currency: 'BRL' })}</span>
                </div>
              )}
            </div>

            <div className="summary-grand-total" style={{ display: 'flex', justifyContent: 'space-between', alignItems: 'center', borderTop: '1px solid #eee', paddingTop: '15px', marginTop: '5px' }}>
              <span style={{ fontSize: '16px', fontWeight: '500' }}>Total</span>
              <strong style={{ fontSize: '24px', fontWeight: '800' }}>{formattedTotal}</strong>
            </div>

          </div>
        </div>

      </div>
    </div>
  );
}

export default Checkout;
"@
$newContent = $lines[0..($start-1)] + $newJSX
Set-Content $file $newContent -Encoding UTF8
pwsh -c "Remove-Item -Path c:\Users\henri\OneDrive\Área de Trabalho\bancosbetel\replace_checkout.ps1 -Force"
